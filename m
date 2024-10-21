From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] Add restart trigger
Date: Mon, 21 Oct 2024 11:26:59 +0000
Message-ID: <350219.patch.babf1530f1de@nixpkgs.nixlore.dev>
In-Reply-To: <350219@nixpkgs.nixlore.dev>
References: <350219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350219/commits/babf1530f1de9d31720f3dde1c02be7189243def
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally tiny-dfr watches for config file changes, but `system.etc.overlay.enable` seems to break it
---
 nixos/modules/hardware/apple-touchbar.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/hardware/apple-touchbar.nix b/nixos/modules/hardware/apple-touchbar.nix
index d1d041099421..091f3fb1ac9d 100644
--- a/nixos/modules/hardware/apple-touchbar.nix
+++ b/nixos/modules/hardware/apple-touchbar.nix
@@ -43,5 +43,7 @@ in
 
     systemd.packages = with pkgs; [ tiny-dfr ];
     services.udev.packages = with pkgs; [ tiny-dfr ];
+
+    systemd.services.tiny-dfr.restartTriggers = [ cfgFile ];
   };
 }
