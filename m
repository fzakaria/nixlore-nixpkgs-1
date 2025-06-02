From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lttng-ust: use GitHub source instead of tarball, add updateScript
Date: Mon, 02 Jun 2025 17:05:08 +0000
Message-ID: <413294.patch.a24c1126ea54@nixpkgs.nixlore.dev>
In-Reply-To: <413294@nixpkgs.nixlore.dev>
References: <413294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413294/commits/a24c1126ea5438e4a95b954248999b215c7a2c94
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lt/lttng-ust/package.nix | 34 +++++++++++++++++++++++----
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/lt/lttng-ust/package.nix b/pkgs/by-name/lt/lttng-ust/package.nix
index cf50c17f57c4..b2f4b71e4535 100644
--- a/pkgs/by-name/lt/lttng-ust/package.nix
+++ b/pkgs/by-name/lt/lttng-ust/package.nix
@@ -1,12 +1,16 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoreconfHook,
   pkg-config,
+  asciidoc,
+  xmlto,
   liburcu,
   numactl,
   python3,
   testers,
+  nix-update-script,
 }:
 
 # NOTE:
@@ -24,9 +28,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "lttng-ust";
   version = "2.13.9";
 
-  src = fetchurl {
-    url = "https://lttng.org/files/lttng-ust/lttng-ust-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-KtbWmlSh2STBikqnojPbEE48wzK83SQOGWv3rb7T9xI=";
+  src = fetchFromGitHub {
+    owner = "lttng";
+    repo = "lttng-ust";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iwMhXUH569ey16C8F4HzU1ebZbn1oyDWOGpSIIokuGA=";
   };
 
   outputs = [
@@ -36,7 +42,12 @@ stdenv.mkDerivation (finalAttrs: {
     "devdoc"
   ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    asciidoc
+    xmlto
+  ];
 
   propagatedBuildInputs = [ liburcu ];
 
@@ -45,6 +56,13 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
+  postPatch = ''
+    # to build the manpages, xmlto uses xmllint which tries to fetch a dtd schema
+    # from the internet - just don't validate to work around this
+    substituteInPlace doc/man/Makefile.am \
+      --replace-fail '$(XMLTO)' '$(XMLTO) --skip-validation'
+  '';
+
   preConfigure = ''
     patchShebangs .
   '';
@@ -59,6 +77,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "v(.+)"
+      ];
+    };
   };
 
   meta = {
