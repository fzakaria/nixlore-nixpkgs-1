From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] libretro.mame2016: workaround issues with GCC13
Date: Sun, 04 Feb 2024 15:35:25 +0000
Message-ID: <286312.patch.7377cc78e467@nixpkgs.nixlore.dev>
In-Reply-To: <286312@nixpkgs.nixlore.dev>
References: <286312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286312/commits/7377cc78e467db609752b164f1da2ec248fdb79a
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/retroarch/cores.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index d52301e01408..e9133ab2c993 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -610,6 +610,8 @@ in
     makeFlags = [ "PYTHON_EXECUTABLE=python3" ];
     # Build failures when this is set to a bigger number
     NIX_BUILD_CORES = 8;
+    # Fix build errors in GCC13
+    NIX_CFLAGS_COMPILE = "-Wno-error -fpermissive";
     meta = {
       description = "Port of MAME ~2016 to libretro, compatible with MAME 0.174 sets";
       license = with lib.licenses; [ bsd3 gpl2Plus ];
