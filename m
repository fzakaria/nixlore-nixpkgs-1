From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ton: 2024.10 -> 2025.03
Date: Mon, 03 Mar 2025 03:58:46 +0000
Message-ID: <386585.patch.f8f15a92adca@nixpkgs.nixlore.dev>
In-Reply-To: <386585@nixpkgs.nixlore.dev>
References: <386585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386585/commits/f8f15a92adcae2bb8d3a6558801993acf52c5908
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/ton/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/to/ton/package.nix b/pkgs/by-name/to/ton/package.nix
index 4423a274ddff..d241c8e4aa2c 100644
--- a/pkgs/by-name/to/ton/package.nix
+++ b/pkgs/by-name/to/ton/package.nix
@@ -14,17 +14,20 @@
   secp256k1,
   zlib,
   nix-update-script,
+  autoconf,
+  automake,
+  libtool,
 }:
 
 stdenv.mkDerivation rec {
   pname = "ton";
-  version = "2024.10";
+  version = "2025.03";
 
   src = fetchFromGitHub {
     owner = "ton-blockchain";
     repo = "ton";
-    rev = "v${version}";
-    hash = "sha256-Eab5tXP5gv9v/hu/Eh2WC/SeJ/bG1u6FKbREKB/ry9c=";
+    tag = "v${version}";
+    hash = "sha256-iqAX/DlNprWosCx40KkbldwZWSwX6RI59ElOhOMNuCI=";
     fetchSubmodules = true;
   };
 
@@ -37,6 +40,8 @@ stdenv.mkDerivation rec {
     cmake
     git
     pkg-config
+    autoconf
+    automake
   ];
 
   buildInputs = [
@@ -48,16 +53,17 @@ stdenv.mkDerivation rec {
     readline
     secp256k1
     zlib
+    libtool
   ];
 
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "Fully decentralized layer-1 blockchain designed by Telegram";
     homepage = "https://ton.org/";
     changelog = "https://github.com/ton-blockchain/ton/blob/v${version}/Changelog.md";
-    license = licenses.lgpl2Only;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ misuzu ];
+    license = lib.licenses.lgpl2Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ misuzu ];
   };
 }
