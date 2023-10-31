From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/throttled: load required kernel module
Date: Tue, 31 Oct 2023 12:58:42 +0000
Message-ID: <264582.patch.1391725fb5ae@nixpkgs.nixlore.dev>
In-Reply-To: <264582@nixpkgs.nixlore.dev>
References: <264582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264582/commits/1391725fb5ae8458a4224e58b8206c03f21e881c
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/throttled.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/throttled.nix b/nixos/modules/services/hardware/throttled.nix
index 9fa495886119..0f1f00348ee8 100644
--- a/nixos/modules/services/hardware/throttled.nix
+++ b/nixos/modules/services/hardware/throttled.nix
@@ -27,6 +27,7 @@ in {
       then pkgs.writeText "throttled.conf" cfg.extraConfig
       else "${pkgs.throttled}/etc/throttled.conf";
 
+    hardware.cpu.x86.msr.enable = true;
     # Kernel 5.9 spams warnings whenever userspace writes to CPU MSRs.
     # See https://github.com/erpalma/throttled/issues/215
     hardware.cpu.x86.msr.settings.allow-writes =
