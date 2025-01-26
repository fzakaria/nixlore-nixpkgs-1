From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/types.nix: allow CA paths in `pathInStore`
Date: Sun, 26 Jan 2025 15:33:25 +0000
Message-ID: <377007.patch.06541776f26f@nixpkgs.nixlore.dev>
In-Reply-To: <377007@nixpkgs.nixlore.dev>
References: <377007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377007/commits/06541776f26f480cad00de5863f0af5f4bfe5c0a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change an attempt to build `nixos` with
`contentAddressedByDefault` fails as:

    $ nix build -f. nixosTests.switchTest
       error: A definition for option `nodes.machine.system.preSwitchChecksScript' is not of type `path in the Nix store'. Definition values:
       - In `/tmp/nixpkgs/nixos/modules/system/activation/pre-switch-check.nix': "/0zp3kfip3vypj8im8wr8w3yay8vid9gsghhnahc539gjj7y7js3s/bin/pre-switch-checks"

This happens because CA paths in `nix` do not have
a `/nix/store` prefix.

The fix accounts for that by leading allowing hash regex.
---
 lib/types.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index e74775d0a27a..068deed19af6 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -577,7 +577,10 @@ rec {
       name = "pathInStore";
       description = "path in the Nix store";
       descriptionClass = "noun";
-      check = x: isStringLike x && builtins.match "${builtins.storeDir}/[^.].*" (toString x) != null;
+      # Note: `contentAddressed = true` derivations don't have a storeDir prefix:
+      # nix-repl> hello.outPath
+      #   "/1121rp0gvr1qya7hvy925g5kjwg66acz6sn1ra1hca09f1z5dsab"
+      check = x: isStringLike x && builtins.match "${builtins.storeDir}/[^.].*|/[A-Za-z0-9]{52}.*" (toString x) != null;
       merge = mergeEqualOption;
     };
 
