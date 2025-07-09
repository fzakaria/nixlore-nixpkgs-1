From: "ern775" <eren.demir2479090@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Minor fixes
Date: Wed, 09 Jul 2025 10:40:04 +0000
Message-ID: <423745.patch.4b5146dd8a0f@nixpkgs.nixlore.dev>
In-Reply-To: <423745@nixpkgs.nixlore.dev>
References: <423745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423745/commits/4b5146dd8a0fb08879931aba98ae4c08089fb095
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: yorenapu <reamflomjaisknuk@outlook.com>
---
 pkgs/by-name/om/omenrgb/package.nix            | 8 ++++----
 pkgs/os-specific/linux/hp-omen-wmi/default.nix | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/om/omenrgb/package.nix b/pkgs/by-name/om/omenrgb/package.nix
index a2975a8f7dc6..c2075a91e002 100644
--- a/pkgs/by-name/om/omenrgb/package.nix
+++ b/pkgs/by-name/om/omenrgb/package.nix
@@ -51,12 +51,12 @@ stdenv.mkDerivation {
     cp backlight.rules $out/etc/udev/rules.d/81-backlight.rules
   '';
 
-  meta = with lib; {
+  meta = {
     description = "GUI for controlling RGB lighting on OMEN laptops for Linux";
     homepage = "https://github.com/lemogne/omenrgb";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ ern775 ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ern775 ];
     mainProgram = "omenrgb";
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/os-specific/linux/hp-omen-wmi/default.nix b/pkgs/os-specific/linux/hp-omen-wmi/default.nix
index 50a202dd1b46..6bdd44d1eaaf 100644
--- a/pkgs/os-specific/linux/hp-omen-wmi/default.nix
+++ b/pkgs/os-specific/linux/hp-omen-wmi/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "ranisalt";
     repo = "hp-omen-linux-module";
-    rev = "${version}";
+    tag = "${version}";
     hash = "sha256-IOXHzcCB0n1InMjeIu3XYEJ4bhbHS3NIlS8/+4XIwkQ=";
   };
 
