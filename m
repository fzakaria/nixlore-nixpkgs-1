From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] fcitx5-mcbopomofo: fix strictDeps build
Date: Thu, 02 Jan 2025 14:38:42 +0000
Message-ID: <370256.patch.943657de1c36@nixpkgs.nixlore.dev>
In-Reply-To: <370256@nixpkgs.nixlore.dev>
References: <370256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370256/commits/943657de1c36d8a24932ff0b64a6980d8f6358f0
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix b/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix
index 698329d15ec2..e5b499f20f8a 100644
--- a/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix
+++ b/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix
@@ -28,16 +28,19 @@ stdenv.mkDerivation rec {
     cmake
     extra-cmake-modules
     gettext
-    json_c
-    icu
-    fmt
     gtest
   ];
 
   buildInputs = [
     fcitx5
+    fmt
+    gtest
+    icu
+    json_c
   ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-DCMAKE_BUILD_TYPE=Release"
   ];
