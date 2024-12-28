From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libretro.mupen64plus: fix build on GCC14
Date: Sat, 28 Dec 2024 20:16:30 +0000
Message-ID: <368916.patch.6be10ade14b0@nixpkgs.nixlore.dev>
In-Reply-To: <368916@nixpkgs.nixlore.dev>
References: <368916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368916/commits/6be10ade14b0a3fcebb1d7acdd6d2e3473786575
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/mupen64plus.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/emulators/libretro/cores/mupen64plus.nix b/pkgs/applications/emulators/libretro/cores/mupen64plus.nix
index bf455e034deb..4e03c0db000c 100644
--- a/pkgs/applications/emulators/libretro/cores/mupen64plus.nix
+++ b/pkgs/applications/emulators/libretro/cores/mupen64plus.nix
@@ -36,6 +36,8 @@ mkLibretroCore {
     "WITH_DYNAREC=${stdenv.hostPlatform.parsed.cpu.name}"
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+
   meta = {
     description = "Libretro port of Mupen64 Plus";
     homepage = "https://github.com/libretro/mupen64plus-libretro-nx";
