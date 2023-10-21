From: "Stefan Doe" <stefan@stfnx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update dhparams.nix
Date: Sat, 21 Oct 2023 17:56:09 +0000
Message-ID: <262590.patch.7da087cb6a14@nixpkgs.nixlore.dev>
In-Reply-To: <262590@nixpkgs.nixlore.dev>
References: <262590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262590/commits/7da087cb6a14afada47688928f97ac730d7c5864
X-GitHub-Login: stfnx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the target directory is a mountpoint (eg. when using Impermanence), the command will fail because "Device or resource busy". So check if its a mountpoint beforehand.
---
 nixos/modules/security/dhparams.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/dhparams.nix b/nixos/modules/security/dhparams.nix
index 9fed7e012b1e..84c9697cd64a 100644
--- a/nixos/modules/security/dhparams.nix
+++ b/nixos/modules/security/dhparams.nix
@@ -163,7 +163,9 @@ in {
           # TODO: Ideally this would be removing the *former* cfg.path, though
           # this does not seem really important as changes to it are quite
           # unlikely
-          rmdir --ignore-fail-on-non-empty ${cfg.path}
+          if ! mountpoint -q "${cfg.path}"; then
+            rmdir --ignore-fail-on-non-empty ${cfg.path}
+          fi
         '';
       };
     } // lib.mapAttrs' (name: { bits, path, ... }: lib.nameValuePair "dhparams-gen-${name}" {
