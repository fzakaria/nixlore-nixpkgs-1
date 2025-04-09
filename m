From: "L-Trump" <ltrump@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xdg-desktop-portal-termfilechooser: 0.4.0 -> 1.0.5
Date: Wed, 09 Apr 2025 01:36:14 +0000
Message-ID: <397257.patch.02b9b44e895a@nixpkgs.nixlore.dev>
In-Reply-To: <397257@nixpkgs.nixlore.dev>
References: <397257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397257/commits/02b9b44e895a9484e3df92ed12d08f98c4a11ff0
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xd/xdg-desktop-portal-termfilechooser/package.nix  | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
index c68627a2cf37..007e93ff39a7 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
@@ -10,15 +10,15 @@
   systemd,
   scdoc,
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-desktop-portal-termfilechooser";
-  version = "0.4.0";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "hunkyburrito";
     repo = "xdg-desktop-portal-termfilechooser";
-    rev = "c35af27e323a492cbb3b19bdd135657ae523caef";
-    hash = "sha256-9bxhKkk5YFBhR2ylcDzlvt4ltYuF174w00EJK5r3aY0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uwUND1K0UCztDS68APZf578zhvVm0BhL3f7dLrdKTHE=";
   };
 
   nativeBuildInputs = [
@@ -44,4 +44,4 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ body20002 ];
     mainProgram = "xdg-desktop-portal-termfilechooser";
   };
-}
+})
