From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.parallel-n64: mark as broken on aarch64-linux
Date: Thu, 20 Mar 2025 08:11:56 +0000
Message-ID: <391509.patch.348e34de2492@nixpkgs.nixlore.dev>
In-Reply-To: <391509@nixpkgs.nixlore.dev>
References: <391509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391509/commits/348e34de2492beca8623ae1604bba95e53fb4f06
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/parallel-n64.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/emulators/libretro/cores/parallel-n64.nix b/pkgs/applications/emulators/libretro/cores/parallel-n64.nix
index 8ef0e6d442bd..7b4d61f82703 100644
--- a/pkgs/applications/emulators/libretro/cores/parallel-n64.nix
+++ b/pkgs/applications/emulators/libretro/cores/parallel-n64.nix
@@ -38,5 +38,11 @@ mkLibretroCore {
     description = "Parallel Mupen64plus rewrite for libretro";
     homepage = "https://github.com/libretro/parallel-n64";
     license = lib.licenses.gpl3Only;
+    badPlatforms = [
+      # ./mupen64plus-core/src/r4300/new_dynarec/arm64/linkage_aarch64.o: in function `.E12':
+      # (.text+0x5b4): relocation truncated to fit: R_AARCH64_CONDBR19 against symbol `invalidate_block' defined in .text section in ./mupen64plus-core/src/r4300/new_dynarec/new_dynarec_64.o
+      # collect2: error: ld returned 1 exit status
+      "aarch64-linux"
+    ];
   };
 }
