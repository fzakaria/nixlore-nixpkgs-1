From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix: Fix example for `nix.settings` option
Date: Tue, 19 Mar 2024 18:16:08 +0000
Message-ID: <297241.patch.372019addb0a@nixpkgs.nixlore.dev>
In-Reply-To: <297241@nixpkgs.nixlore.dev>
References: <297241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297241/commits/372019addb0a875c4e9800caf27b2db710be0e06
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attribute sets aren't valid option values, needs to be a list
---
 nixos/modules/config/nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index bce6fd5e5028..a40953a3a3c9 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -352,7 +352,7 @@ in
             show-trace = true;
 
             system-features = [ "big-parallel" "kvm" "recursive-nix" ];
-            sandbox-paths = { "/bin/sh" = "''${pkgs.busybox-sandbox-shell.out}/bin/busybox"; };
+            sandbox-paths = [ "/bin/sh=''${pkgs.busybox-sandbox-shell.out}/bin/busybox" ];
           }
         '';
         description = lib.mdDoc ''
