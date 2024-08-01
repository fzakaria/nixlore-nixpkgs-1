From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/kernel: keep order between systemd-modules-load.service and normal units in nixos-rebuild switch
Date: Thu, 01 Aug 2024 13:59:42 +0000
Message-ID: <331534.patch.9d8d44317d20@nixpkgs.nixlore.dev>
In-Reply-To: <331534@nixpkgs.nixlore.dev>
References: <331534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331534/commits/9d8d44317d207c0ff16c1732ddaef6524fb49282
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partial fix of https://github.com/NixOS/nixpkgs/issues/334017.
---
 nixos/modules/system/boot/kernel.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 4854119b2538..1728705bbeaf 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -373,6 +373,9 @@ in
 
         systemd.services.systemd-modules-load =
           { wantedBy = [ "multi-user.target" ];
+            # partial fix for https://github.com/NixOS/nixpkgs/issues/334017
+            requiredBy = [ "sysinit-reactivation.target" ];
+            before = [ "sysinit-reactivation.target" ];
             restartTriggers = [ kernelModulesConf ];
             serviceConfig =
               { # Ignore failed module loads.  Typically some of the
