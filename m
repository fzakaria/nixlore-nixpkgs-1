From: "eymeric" <eymericdechelette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] antares: add .desktop file install
Date: Tue, 05 Nov 2024 18:36:11 +0000
Message-ID: <353884.patch.6e6014a78c6f@nixpkgs.nixlore.dev>
In-Reply-To: <353884@nixpkgs.nixlore.dev>
References: <353884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353884/commits/6e6014a78c6f869dca097eea4d2f3b63881335bf
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4fec5df9087951b55334aa3052e47c058c759a6e)
---
 pkgs/by-name/an/antares/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/an/antares/package.nix b/pkgs/by-name/an/antares/package.nix
index eea89f2ff8dd..e5cc1e500a47 100644
--- a/pkgs/by-name/an/antares/package.nix
+++ b/pkgs/by-name/an/antares/package.nix
@@ -4,6 +4,8 @@
   buildNpmPackage,
   electron,
   nodejs,
+  makeDesktopItem,
+  copyDesktopItems,
 }:
 
 buildNpmPackage rec {
@@ -28,6 +30,8 @@ buildNpmPackage rec {
 
   buildInputs = [ nodejs ];
 
+  nativeBuildInputs = [ copyDesktopItems ];
+
   npmBuildScript = "compile";
 
   installPhase = ''
@@ -38,12 +42,30 @@ buildNpmPackage rec {
     makeWrapper ${lib.getExe electron} $out/bin/antares \
       --add-flags $out/lib/node_modules/antares/main.js
     runHook postInstall
+
+    # Install icon files
+    mkdir -pv $out/share/icon/
+    cp assets/icon.ico $out/share/icon/antares.ico
   '';
 
   npmFlags = [ "--legacy-peer-deps" ];
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
   env.PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      desktopName = "Antares SQL";
+      exec = pname;
+      icon = pname;
+      terminal = false;
+      type = "Application";
+      startupWMClass = pname;
+      comment = "A modern, fast and productivity driven SQL client with a focus in UX";
+      categories = [ "Development" ];
+    })
+  ];
+
   meta = with lib; {
     description = "Modern, fast and productivity driven SQL client with a focus in UX";
     homepage = "https://github.com/antares-sql/antares";
