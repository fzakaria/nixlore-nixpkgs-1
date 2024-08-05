From: "WheelsForReals" <6102222+WheelsForReals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {blackmagic-desktop-video,decklink}: 14.0.1a2 -> 14.1a1
Date: Mon, 05 Aug 2024 23:40:47 +0000
Message-ID: <332599.patch.a6b6096a1307@nixpkgs.nixlore.dev>
In-Reply-To: <332599@nixpkgs.nixlore.dev>
References: <332599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332599/commits/a6b6096a1307111607f96d9f1f127b4029bd41cb
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bl/blackmagic-desktop-video/package.nix        | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
index 211ee2fce81f..a9a0e6b3d893 100644
--- a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
+++ b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
@@ -10,7 +10,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "blackmagic-desktop-video";
-  version = "14.0.1a2";
+  version = "14.1a1";
 
   buildInputs = [
     autoPatchelfHook
@@ -23,14 +23,16 @@ stdenv.mkDerivation (finalAttrs: {
   # blame blackmagicdesign.
   src =
     let
-    # from the URL that the POST happens to, see browser console
-      DOWNLOADID = "d73a63095b6a4a189916fb2baa5a0ef3";
+      # from the URL the download page where you click the "only download" button is at
+      REFERID = "93b33ad64a244cd5b95ec9d373e8d2e1";
+      # from the URL that the POST happens to, see browser console
+      DOWNLOADID = "0f544a89ce204df6818079a2f18c76a7";
     in
     runCommandLocal "${finalAttrs.pname}-${lib.versions.majorMinor finalAttrs.version}-src.tar.gz"
       {
         outputHashMode = "recursive";
         outputHashAlgo = "sha256";
-        outputHash = "sha256-jkKzUqfirvsVIefjWLx4NlqznXanWDtvhTsIThWFTo4=";
+        outputHash = "sha256-1Cv7VQHhHcM53DKa15lJJVJmdiGUHNTYPTbX+VghQOc=";
 
         impureEnvVars = lib.fetchers.proxyImpureEnvVars;
 
@@ -39,9 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
         # ENV VARS
         SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
-        inherit DOWNLOADID;
-        # from the URL the download page where you click the "only download" button is at
-        REFERID = "76801bc1d84147da9cb1a16e663ac33e";
+        inherit REFERID;
         SITEURL = "https://www.blackmagicdesign.com/api/register/us/download/${DOWNLOADID}";
 
         USERAGENT = builtins.concatStringsSep " " [
