From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems.loongarch64-multiplatform: init
Date: Tue, 29 Apr 2025 00:19:47 +0000
Message-ID: <402689.patch.99887950106c@nixpkgs.nixlore.dev>
In-Reply-To: <402689@nixpkgs.nixlore.dev>
References: <402689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402689/commits/99887950106c637aeb8197d2295409d1932248de
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/platforms.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 8e3f3621698b..9c9010b9fb46 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -583,6 +583,14 @@ rec {
       # https://github.com/llvm/llvm-project/pull/132173
       cmodel = "medium";
     };
+    linux-kernel = {
+      name = "loongarch-multiplatform";
+      target = "vmlinuz.efi";
+      autoModules = true;
+      preferBuiltin = true;
+      baseConfig = "defconfig";
+      DTB = true;
+    };
   };
 
   # This function takes a minimally-valid "platform" and returns an
@@ -611,6 +619,9 @@ rec {
     else if platform.isAarch64 then
       if platform.isDarwin then apple-m1 else aarch64-multiplatform
 
+    else if platform.isLoongArch64 then
+      loongarch64-multiplatform
+
     else if platform.isRiscV then
       riscv-multiplatform
 
