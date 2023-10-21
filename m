From: "Stefan Doe" <stefan@stfnx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add check before deleting directory
Date: Sat, 21 Oct 2023 18:14:55 +0000
Message-ID: <262592.patch.ebad9447c203@nixpkgs.nixlore.dev>
In-Reply-To: <262592@nixpkgs.nixlore.dev>
References: <262592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262592/commits/ebad9447c203dbe5eb8569388eab96ba58ed85b2
X-GitHub-Login: stfnx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
