From: "Nicolas Patry" <patry.nicolas@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fixing the nsight_compute overide.
Date: Sun, 23 Feb 2025 17:24:11 +0000
Message-ID: <384560.patch.ff220ff4c0ba@nixpkgs.nixlore.dev>
In-Reply-To: <384560@nixpkgs.nixlore.dev>
References: <384560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384560/commits/ff220ff4c0ba0aee40081c057f82529bf61265f8
X-GitHub-Login: Narsil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/cuda/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
index d6fac113a453..d6b457e99232 100644
--- a/pkgs/development/cuda-modules/cuda/overrides.nix
+++ b/pkgs/development/cuda-modules/cuda/overrides.nix
@@ -329,7 +329,7 @@ filterAndCreateOverrides {
         moveToOutput 'ncu-ui' "''${!outputBin}/bin"
         moveToOutput 'host/*' "''${!outputBin}/bin"
         moveToOutput 'target/*' "''${!outputBin}/bin"
-        wrapQtApp "$bin/bin/host/linux-desktop-glibc_2_11_3-x64/ncu-ui.bin"
+        wrapQtApp "''${!outputBin}/bin/host/linux-desktop-glibc_2_11_3-x64/ncu-ui.bin"
       '';
       brokenConditions = prevAttrs.brokenConditions // {
         "Qt 5 missing (<2022.2.0)" = !(versionOlder version "2022.2.0" -> qt5 != null);
