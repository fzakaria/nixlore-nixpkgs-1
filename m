From: "MrQubo" <jakub.jakub.nowak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix ananicy on hardened kernel
Date: Mon, 02 Dec 2024 02:37:04 +0000
Message-ID: <360947.patch.169fda686963@nixpkgs.nixlore.dev>
In-Reply-To: <360947@nixpkgs.nixlore.dev>
References: <360947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360947/commits/169fda6869630c64ed45b5c0f00284700ac0ce5b
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ananicy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/ananicy.nix b/nixos/modules/services/misc/ananicy.nix
index 2129868a2919..5731f93ae50a 100644
--- a/nixos/modules/services/misc/ananicy.nix
+++ b/nixos/modules/services/misc/ananicy.nix
@@ -22,7 +22,7 @@ let
   # Ananicy-CPP with BPF is not supported on hardened kernels https://github.com/NixOS/nixpkgs/issues/327382
   finalPackage =
     if (servicename == "ananicy-cpp" && config.boot.kernelPackages.isHardened) then
-      (cfg.package { withBpf = false; })
+      (cfg.package.override { withBpf = false; })
     else
       cfg.package;
 in
