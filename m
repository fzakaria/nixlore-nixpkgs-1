From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] sdl3: reenable OpenGL on darwin
Date: Fri, 20 Jun 2025 07:40:55 +0000
Message-ID: <418358.patch.ab043ec6bbc9@nixpkgs.nixlore.dev>
In-Reply-To: <418358@nixpkgs.nixlore.dev>
References: <418358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418358/commits/ab043ec6bbc90cdc20ae3fdd193328feafb342ee
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit disabling libGL stubs on darwin [1] caused sdl3 derivation to
disable OpenGL support due to it being predicated on libGL availability
on host system.

[1]: 4727c8692f2abed91768dce93cc7d54e8c7c03c2

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
(cherry picked from commit 57282c6a1c914595d8dbd472577985c765763ddd)
---
 pkgs/by-name/sd/sdl3/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index c7712ef91382..7824ad3ed025 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -39,7 +39,10 @@
   ibusSupport ? stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isDarwin,
   jackSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
   libdecorSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
-  openglSupport ? lib.meta.availableOn stdenv.hostPlatform libGL,
+  openglSupport ?
+    lib.meta.availableOn stdenv.hostPlatform libGL
+    # libGL is null on Darwin because we use system version
+    || stdenv.hostPlatform.isDarwin,
   pipewireSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
   pulseaudioSupport ?
     config.pulseaudio or stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
