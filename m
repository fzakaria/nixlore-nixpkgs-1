From: "Adrian Pistol" <vifino@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libnvme: 1.9 -> 1.10
Date: Sat, 03 Aug 2024 11:38:58 +0000
Message-ID: <331966.patch.cca7b43071a9@nixpkgs.nixlore.dev>
In-Reply-To: <331966@nixpkgs.nixlore.dev>
References: <331966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331966/commits/cca7b43071a9088b8212b6fc499a46779c0d97e9
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libnvme/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/libnvme/default.nix b/pkgs/os-specific/linux/libnvme/default.nix
index 4d86812698e5..3209539f020f 100644
--- a/pkgs/os-specific/linux/libnvme/default.nix
+++ b/pkgs/os-specific/linux/libnvme/default.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnvme";
-  version = "1.9";
+  version = "1.10";
 
   outputs = [ "out" ] ++ lib.optionals withDocs [ "man" ];
 
@@ -26,12 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "linux-nvme";
     repo = "libnvme";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-nXzYbj4BDxFii30yR+aTgqjQfyYMFiAIcV/OHI2y5Ws=";
+    hash = "sha256-guNABLpDKdWDE79gxoNq0ukAUE7CnMw5QRXA3rl3Dk4=";
   };
 
   postPatch = ''
     patchShebangs scripts
-    substituteInPlace test/sysfs/sysfs-tree-diff.sh \
+    substituteInPlace test/sysfs/tree-diff.sh test/config/config-diff.sh \
       --replace-fail /bin/bash ${bash}/bin/bash
   '';
 
