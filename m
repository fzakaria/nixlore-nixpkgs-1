From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] Revert "sdl3: reenable OpenGL on darwin"
Date: Fri, 20 Jun 2025 07:41:09 +0000
Message-ID: <418358.patch.8c55f3d46c4e@nixpkgs.nixlore.dev>
In-Reply-To: <418358@nixpkgs.nixlore.dev>
References: <418358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418358/commits/8c55f3d46c4e4af631c5694cf554604659ea8201
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is no longer necessary now that
9338d924dbe0c6b93daec3bf435322812fd176fe has been reverted.

This reverts commit 57282c6a1c914595d8dbd472577985c765763ddd.

(cherry picked from commit 57043c2a816d16226074dda0af81232d758307dd)
---
 pkgs/by-name/sd/sdl3/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index 7824ad3ed025..c7712ef91382 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -39,10 +39,7 @@
   ibusSupport ? stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isDarwin,
   jackSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
   libdecorSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
-  openglSupport ?
-    lib.meta.availableOn stdenv.hostPlatform libGL
-    # libGL is null on Darwin because we use system version
-    || stdenv.hostPlatform.isDarwin,
+  openglSupport ? lib.meta.availableOn stdenv.hostPlatform libGL,
   pipewireSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
   pulseaudioSupport ?
     config.pulseaudio or stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
