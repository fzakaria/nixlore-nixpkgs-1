From: =?utf-8?q?Pierre-=C3=89tienne_Meunier?= <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchPypi: if the computed URL doesn't exist, fetch metadata to find a valid URL
Date: Wed, 09 Oct 2024 16:01:52 +0000
Message-ID: <347523.patch.954619bf204d@nixpkgs.nixlore.dev>
In-Reply-To: <347523@nixpkgs.nixlore.dev>
References: <347523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347523/commits/954619bf204dedfdd37ae0a4b636153d09e218cf
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchpypi/default.nix | 55 ++++++++++++++++++++----
 pkgs/build-support/fetchurl/builder.sh   |  2 +-
 pkgs/build-support/fetchurl/default.nix  | 12 +++++-
 3 files changed, 58 insertions(+), 11 deletions(-)

diff --git a/pkgs/build-support/fetchpypi/default.nix b/pkgs/build-support/fetchpypi/default.nix
index ebd277cd2bdf..4ac474d8bcc9 100644
--- a/pkgs/build-support/fetchpypi/default.nix
+++ b/pkgs/build-support/fetchpypi/default.nix
@@ -1,8 +1,10 @@
 # `fetchPypi` function for fetching artifacts from PyPI.
-{ fetchurl
-, makeOverridable
+{
+  fetchurl,
+  makeOverridable,
+  jq,
+  cacert,
 }:
-
 let
   computeUrl = {format ? "setuptools", ... } @attrs: let
     computeWheelUrl = {pname, version, dist ? "py2.py3", python ? "py2.py3", abi ? "none", platform ? "any"}:
@@ -18,11 +20,48 @@ let
       else if format == "setuptools" then computeSourceUrl
       else throw "Unsupported format ${format}");
 
-  in compute (builtins.removeAttrs attrs ["format"]);
 
-in makeOverridable( {format ? "setuptools", sha256 ? "", hash ? "", ... } @attrs:
+  in compute (builtins.removeAttrs attrs ["format"]);
+in
+makeOverridable (
+  {
+    format ? "setuptools",
+    sha256 ? "",
+    hash ? "",
+    pname,
+    version,
+    checkTls ? false,
+    ...
+  }@attrs:
   let
-    url = computeUrl (builtins.removeAttrs attrs ["sha256" "hash"]) ;
-  in fetchurl {
-    inherit url sha256 hash;
+    url = computeUrl (builtins.removeAttrs attrs ["sha256" "hash" "checkTls"]);
+    packagetype = if format == "wheel" then "wheel" else "sdist";
+  in
+  (fetchurl {
+    inherit
+      sha256
+      hash;
+      name = baseNameOf url;
+
+      urlScript =
+      ''
+curl=(
+    curl
+    --location
+    --max-redirs 20
+    --retry 3
+    --disable-epsv
+    --cookie-jar cookies
+    --user-agent "curl/$curlVersion Nixpkgs/$nixpkgsVersion"
+)
+
+${if checkTls then "SSL_CERT_FILE = ${cacert}/etc/ssl/certs/ca-bundle.crt" else "/no-cert-file.crt"}
+
+if ! [ -f "$SSL_CERT_FILE" ]; then
+    curl+=(--insecure)
+fi
+
+$\{curl[@]\} https://pypi.org/pypi/${pname}/json  | ${jq}/bin/jq -r '.releases."${version}".[] | select(.packagetype == "${packagetype}") .url'
+'';
   })
+)
diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index a82728ef1025..6591db0e3f94 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -106,7 +106,7 @@ tryHashedMirrors() {
 set -o noglob
 
 urls2=
-for url in $urls; do
+for url in $urls $(eval " $urlScript"); do
     if test "${url:0:9}" != "mirror://"; then
         urls2="$urls2 $url"
     else
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index e4a70743334b..bf39292d7472 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -57,6 +57,11 @@ in
   # locations.  They are tried in order.
   urls ? [ ],
 
+  # In addition to `url` and `urls`, a bash script that outputs URLs
+  # on its standard output (one URL per line). They are tried in
+  # order.
+  urlScript ? "",
+
   # Additional curl options needed for the download to succeed.
   # Warning: Each space (no matter the escaping) will start a new argument.
   # If you wish to pass arguments with spaces, use `curlOptsList`
@@ -127,8 +132,9 @@ let
       (if lib.isList urls then urls else throw "`urls` is not a list")
     else if urls == [ ] && url != "" then
       (if lib.isString url then [ url ] else throw "`url` is not a string")
-    else
-      throw "fetchurl requires either `url` or `urls` to be set";
+    else if urlScript == "" then
+      throw "fetchurl requires either `url` or `urls` to be set"
+    else [];
 
   hash_ =
     if
@@ -213,6 +219,8 @@ stdenvNoCC.mkDerivation (
 
     urls = urls_;
 
+    inherit urlScript;
+
     # If set, prefer the content-addressable mirrors
     # (http://tarballs.nixos.org) over the original URLs.
     preferHashedMirrors = true;
