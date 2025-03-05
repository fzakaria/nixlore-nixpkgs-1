From: "34j" <34j.github@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monado: set VIT_SYSTEM_LIBRARY_PATH so that libbasalt.so can be found
Date: Wed, 05 Mar 2025 07:44:49 +0000
Message-ID: <387220.patch.3290948518c5@nixpkgs.nixlore.dev>
In-Reply-To: <387220@nixpkgs.nixlore.dev>
References: <387220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387220/commits/3290948518c5fe07a76acdff7d24e4d6a6114a30
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 783dff1c6f8e2da58a93408fb1f5f050199a8cc8)
---
 nixos/modules/services/hardware/monado.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
index 137b63c77420..0fa401c35934 100644
--- a/nixos/modules/services/hardware/monado.nix
+++ b/nixos/modules/services/hardware/monado.nix
@@ -80,6 +80,8 @@ in
           XRT_COMPOSITOR_LOG = mkDefault "debug";
           XRT_PRINT_OPTIONS = mkDefault "on";
           IPC_EXIT_ON_DISCONNECT = mkDefault "off";
+          # Needed to avoid libbasalt.so: cannot open shared object file: No such file or directory
+          VIT_SYSTEM_LIBRARY_PATH = mkDefault "${pkgs.basalt-monado}/lib/libbasalt.so";
         };
 
         preStart = mkIf cfg.forceDefaultRuntime ''
