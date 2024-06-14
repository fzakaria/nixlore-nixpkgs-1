From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] moonlight-qt: New upstream deps libplacebo and vulkan-headers
Date: Fri, 14 Jun 2024 07:21:22 +0000
Message-ID: <319743.patch.bc8e771f1d8b@nixpkgs.nixlore.dev>
In-Reply-To: <319743@nixpkgs.nixlore.dev>
References: <319743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319743/commits/bc8e771f1d8bde197449194f04218618d76f760b
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/moonlight-qt/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/moonlight-qt/default.nix b/pkgs/applications/misc/moonlight-qt/default.nix
index 47a594995609..43e0af9b4f07 100644
--- a/pkgs/applications/misc/moonlight-qt/default.nix
+++ b/pkgs/applications/misc/moonlight-qt/default.nix
@@ -5,6 +5,7 @@
 , wrapQtAppsHook
 , pkg-config
 , qmake
+, vulkan-headers
 , qtquickcontrols2
 , SDL2
 , SDL2_ttf
@@ -16,6 +17,7 @@
 , openssl
 , libopus
 , ffmpeg
+, libplacebo
 , wayland
 , darwin
 }:
@@ -54,6 +56,7 @@ stdenv.mkDerivation rec {
     wrapQtAppsHook
     pkg-config
     qmake
+    vulkan-headers
   ];
 
   buildInputs = [
@@ -63,6 +66,7 @@ stdenv.mkDerivation rec {
     openssl
     libopus
     ffmpeg
+    libplacebo
   ] ++ lib.optionals stdenv.isLinux [
     libva
     libvdpau
