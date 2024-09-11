From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/samba: ensure global section is always first
Date: Wed, 11 Sep 2024 21:30:56 +0000
Message-ID: <341257.patch.1f06af995264@nixpkgs.nixlore.dev>
In-Reply-To: <341257@nixpkgs.nixlore.dev>
References: <341257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341257/commits/1f06af995264adff2bdd01cf0b3895006cdac9c2
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The order of the [global] section matters as settings
defined there are only applied to shares that are defines
after it.
---
 nixos/modules/services/network-filesystems/samba.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
index 2b46a14b672a..f236d44d5d0e 100644
--- a/nixos/modules/services/network-filesystems/samba.nix
+++ b/nixos/modules/services/network-filesystems/samba.nix
@@ -6,7 +6,11 @@ let
   cfg = config.services.samba;
 
   settingsFormat = pkgs.formats.ini { };
-  configFile = settingsFormat.generate "smb.conf" cfg.settings;
+  # Ensure the global section is always first
+  globalConfigFile = settingsFormat.generate "smb-global.conf" { global = cfg.settings.global; };
+  sharesConfigFile = settingsFormat.generate "smb-shares.conf" (lib.removeAttrs cfg.settings [ "global" ]);
+
+  configFile = pkgs.concatText "smb.conf" [ globalConfigFile sharesConfigFile ];
 
 in
 
