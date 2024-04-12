From: "Someone Serge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] glfw3: retain a reference to libwayland-client.so
Date: Fri, 12 Apr 2024 19:09:15 +0000
Message-ID: <303682.patch.a4ebe70f13c1@nixpkgs.nixlore.dev>
In-Reply-To: <303682@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682/commits/a4ebe70f13c1f9d422d73bfab8fdbd203d4d64b7
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glfw may dlopen libwayland-client.so.
This was observed when testing .#imgui.tests.demo
---
 pkgs/development/libraries/glfw/3.x.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/glfw/3.x.nix b/pkgs/development/libraries/glfw/3.x.nix
index 5e0b6adbb226..67d5a0095148 100644
--- a/pkgs/development/libraries/glfw/3.x.nix
+++ b/pkgs/development/libraries/glfw/3.x.nix
@@ -53,6 +53,11 @@ stdenv.mkDerivation rec {
       --replace "libxkbcommon.so.0" "${lib.getLib libxkbcommon}/lib/libxkbcommon.so.0"
   '';
 
+  # glfw may dlopen libwayland-client.so:
+  postFixup = lib.optionalString stdenv.isLinux ''
+    patchelf ''${!outputLib}/lib/libglfw.so --add-rpath ${lib.getLib wayland}/lib
+  '';
+
   meta = with lib; {
     description = "Multi-platform library for creating OpenGL contexts and managing input, including keyboard, mouse, joystick and time";
     homepage = "https://www.glfw.org/";
