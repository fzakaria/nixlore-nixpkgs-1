From: "Michael Adler" <therisen06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensnitch: conditionally configure system-fw
Date: Tue, 18 Jun 2024 14:09:15 +0000
Message-ID: <320796.patch.dbdc74c60d05@nixpkgs.nixlore.dev>
In-Reply-To: <320796@nixpkgs.nixlore.dev>
References: <320796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320796/commits/dbdc74c60d056c148d280057204e7fb8e6e531c4
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If opensnitch's system-fw.json points to the (immutable!) nix store,
configuring the firewall at runtime is not possible. To address this,
only set up the system-fw symlink if it does not already exist. This
change allows advanced users to provide their own custom system-fw
configuration.
---
 nixos/modules/services/security/opensnitch.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
index 6e2f6ca73b77..5cbe2d3f39ae 100644
--- a/nixos/modules/services/security/opensnitch.nix
+++ b/nixos/modules/services/security/opensnitch.nix
@@ -197,7 +197,7 @@ in {
       };
       tmpfiles.rules = [
         "d ${cfg.settings.Rules.Path} 0750 root root - -"
-        "L+ /etc/opensnitchd/system-fw.json - - - - ${pkgs.opensnitch}/etc/opensnitchd/system-fw.json"
+        "L /etc/opensnitchd/system-fw.json - - - - ${pkgs.opensnitch}/etc/opensnitchd/system-fw.json"
       ];
     };
 
