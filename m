From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mactracker: add update script
Date: Sun, 05 Jan 2025 09:23:15 +0000
Message-ID: <371090.patch.07679c4cc190@nixpkgs.nixlore.dev>
In-Reply-To: <371090@nixpkgs.nixlore.dev>
References: <371090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371090/commits/07679c4cc1909da9a0709382e4f48caa0904c360
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mactracker/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/ma/mactracker/package.nix b/pkgs/by-name/ma/mactracker/package.nix
index faf8d004e70a..5b5cdc6cb259 100644
--- a/pkgs/by-name/ma/mactracker/package.nix
+++ b/pkgs/by-name/ma/mactracker/package.nix
@@ -3,6 +3,12 @@
   stdenvNoCC,
   fetchurl,
   unzip,
+  writeShellApplication,
+  curl,
+  cacert,
+  libxml2,
+  xmlstarlet,
+  common-updater-scripts,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -31,6 +37,22 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "mactracker-update-script";
+    runtimeInputs = [
+      curl
+      cacert
+      libxml2
+      xmlstarlet
+      common-updater-scripts
+    ];
+    text = ''
+      url="https://mactracker.ca/releasenotes-mac.html"
+      version=$(curl -s "$url" | xmllint -html -xmlout - | xmlstarlet sel -t -v "//faq/h5[1]")
+      update-source-version mactracker "$version"
+    '';
+  });
+
   meta = {
     description = "Mactracker provides detailed information on every Apple Macintosh, iPod, iPhone, iPad, and Apple Watch ever made";
     homepage = "https://mactracker.ca";
