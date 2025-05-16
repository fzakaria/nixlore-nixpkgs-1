From: "Rishabh5321" <40533251+Rishabh5321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luminance: fix GSettings schemas
Date: Fri, 16 May 2025 07:53:31 +0000
Message-ID: <407547.patch.65fce93bbb06@nixpkgs.nixlore.dev>
In-Reply-To: <407547@nixpkgs.nixlore.dev>
References: <407547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407547/commits/65fce93bbb068ca7af3d2292e71796d28fd7c710
X-GitHub-Login: Rishabh5321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
