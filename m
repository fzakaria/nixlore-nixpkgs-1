From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-directory-connector: fix segfault at startup
Date: Sat, 19 Apr 2025 00:55:07 +0000
Message-ID: <399905.patch.895ed0db9d5d@nixpkgs.nixlore.dev>
In-Reply-To: <399905@nixpkgs.nixlore.dev>
References: <399905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399905/commits/895ed0db9d5df305ef1d3ad2bae8e6ab4fd691f3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bitwarden-directory-connector/default.nix        | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/security/bitwarden-directory-connector/default.nix b/pkgs/tools/security/bitwarden-directory-connector/default.nix
index f7ee00e9eb87..ecdbed31a272 100644
--- a/pkgs/tools/security/bitwarden-directory-connector/default.nix
+++ b/pkgs/tools/security/bitwarden-directory-connector/default.nix
@@ -1,13 +1,13 @@
 {
   lib,
   buildNpmPackage,
-  electron,
+  electron_33,
   fetchFromGitHub,
   buildPackages,
   python3,
   pkg-config,
   libsecret,
-  nodejs_22,
+  nodejs_20,
 }:
 
 let
@@ -20,7 +20,7 @@ let
     buildNpmPackage rec {
       pname = name;
       version = "2025.4.0";
-      nodejs = nodejs_22;
+      nodejs = nodejs_20;
 
       src = fetchFromGitHub {
         owner = "bitwarden";
@@ -76,14 +76,14 @@ in
 
       npm exec electron-builder -- \
         --dir \
-        -c.electronDist=${electron.dist} \
-        -c.electronVersion=${electron.version} \
+        -c.electronDist=${electron_33.dist} \
+        -c.electronVersion=${electron_33.version} \
         -c.npmRebuild=false
 
       mkdir -p $out/share/bitwarden-directory-connector $out/bin
       cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/share/bitwarden-directory-connector
 
-      makeWrapper ${lib.getExe electron} $out/bin/bitwarden-directory-connector \
+      makeWrapper ${lib.getExe electron_33} $out/bin/bitwarden-directory-connector \
         --add-flags $out/share/bitwarden-directory-connector/resources/app.asar \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
         --set-default ELECTRON_IS_DEV 0 \
