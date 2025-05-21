From: "Rishabh5321" <40533251+Rishabh5321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] luminance: fix GSettings schemas
Date: Wed, 21 May 2025 16:47:31 +0000
Message-ID: <409481.patch.17817436ebcd@nixpkgs.nixlore.dev>
In-Reply-To: <409481@nixpkgs.nixlore.dev>
References: <409481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409481/commits/17817436ebcde2d6d86d22654dcd1ffd85adcd2c
X-GitHub-Login: TheTaoOfSu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 65fce93bbb068ca7af3d2292e71796d28fd7c710)
---
 pkgs/by-name/lu/luminance/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/lu/luminance/package.nix b/pkgs/by-name/lu/luminance/package.nix
index f885fbe7f653..e9b85e10182d 100644
--- a/pkgs/by-name/lu/luminance/package.nix
+++ b/pkgs/by-name/lu/luminance/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   gtk4,
   installShellFiles,
+  wrapGAppsHook4,
   libadwaita,
   nix-update-script,
   pkg-config,
@@ -38,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     installShellFiles
     pkg-config
+    wrapGAppsHook4
   ];
 
   buildInputs = [
@@ -56,6 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 install_files/com.sidevesh.Luminance.desktop -t $out/share/applications
     install -Dm644 install_files/com.sidevesh.Luminance.gschema.xml -t $out/share/glib-2.0/schemas
 
+    glib-compile-schemas $out/share/glib-2.0/schemas
+
     mv icons $out/share/icons
     rm $out/share/icons/com.sidevesh.luminance.Source.svg
   '';
