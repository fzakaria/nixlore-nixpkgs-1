From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] moonlight-qt: New upstream deps libplacebo and vulkan-headers
Date: Wed, 03 Jul 2024 13:13:54 +0000
Message-ID: <324337.patch.dc5b8ad29c4f@nixpkgs.nixlore.dev>
In-Reply-To: <324337@nixpkgs.nixlore.dev>
References: <324337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324337/commits/dc5b8ad29c4f62127e3ceddd18e860be7664f74c
X-GitHub-Login: arielhernandezmusa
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
