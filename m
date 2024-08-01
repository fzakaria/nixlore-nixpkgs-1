From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/udev: keep order between systemd-udevd.service and normal units in nixos-rebuild switch
Date: Thu, 01 Aug 2024 13:59:43 +0000
Message-ID: <331534.patch.463261551181@nixpkgs.nixlore.dev>
In-Reply-To: <331534@nixpkgs.nixlore.dev>
References: <331534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331534/commits/463261551181c24c5df923464945d2505fe2a7d2
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partial fix of https://github.com/NixOS/nixpkgs/issues/334017.
---
 nixos/modules/services/hardware/udev.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 67956fdd6c76..9534cbed95f3 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -438,6 +438,9 @@ in
 
     systemd.services.systemd-udevd =
       { restartTriggers = cfg.packages;
+        # partial fix for https://github.com/NixOS/nixpkgs/issues/334017
+        requiredBy = [ "sysinit-reactivation.target" ];
+        before = [ "sysinit-reactivation.target" ];
       };
 
   };
