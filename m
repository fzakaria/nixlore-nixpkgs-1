From: "Shiphan" <140245703+Shiphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-mcbopomofo: enable strictDeps
Date: Mon, 17 Feb 2025 06:47:53 +0000
Message-ID: <382760.patch.16a1ed480291@nixpkgs.nixlore.dev>
In-Reply-To: <382760@nixpkgs.nixlore.dev>
References: <382760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382760/commits/16a1ed4802915d40432e047a1a8fa5d12f9ff1b0
X-GitHub-Login: Shiphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix b/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix
index fe64e911576b..35361b499756 100644
--- a/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix
+++ b/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix
@@ -28,10 +28,10 @@ stdenv.mkDerivation rec {
     cmake
     extra-cmake-modules
     gettext
-    gtest
   ];
 
   buildInputs = [
+    extra-cmake-modules
     fcitx5
     fmt
     gtest
@@ -39,6 +39,8 @@ stdenv.mkDerivation rec {
     json_c
   ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-DCMAKE_BUILD_TYPE=Release"
   ];
