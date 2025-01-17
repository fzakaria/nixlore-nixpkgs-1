From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nixpkgs-flake: enable flakes in systems built from flakes
Date: Fri, 17 Jan 2025 04:33:46 +0000
Message-ID: <374460.patch.cee59bf4e3ff@nixpkgs.nixlore.dev>
In-Reply-To: <374460@nixpkgs.nixlore.dev>
References: <374460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374460/commits/cee59bf4e3ff3abb8e9974e73d8540600b6237d9
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes <nixpkgs> work.

If you don't enable flakes and you use a flake reference in NIX_PATH,
you get this:

```
~ » NIX_PATH=nixpkgs=flake:nixpkgs nix-instantiate --experimental-features '' --eval --expr 'with import <nixpkgs> {}; hello'
error:
       … while calling the 'import' builtin
         at «string»:1:6:
            1| with import <nixpkgs> {}; hello
             |      ^

       … while calling the 'findFile' builtin
         at «string»:1:14:
            1| with import <nixpkgs> {}; hello
             |              ^

       error: experimental Lix feature 'flakes' is disabled; use '--extra-experimental-features flakes' to override
```

The thing with this is that auto-enabling flakes in the resulting system
isn't so silly if you are building the system from a flake such that
<nixpkgs> is not from a channel, and it is quite bad UX for <nixpkgs> to
not work.

Fixes: https://github.com/NixOS/nixpkgs/issues/292465
---
 nixos/modules/misc/nixpkgs-flake.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/misc/nixpkgs-flake.nix b/nixos/modules/misc/nixpkgs-flake.nix
index 912f7a11fa36..8f06843f9328 100644
--- a/nixos/modules/misc/nixpkgs-flake.nix
+++ b/nixos/modules/misc/nixpkgs-flake.nix
@@ -106,6 +106,12 @@ in
           [ "nixpkgs=flake:nixpkgs" ]
           ++ lib.optional config.nix.channel.enable "/nix/var/nix/profiles/per-user/root/channels"
         );
+        # Nix will not accept a NIX_PATH with `flake:foo` in it unless flakes
+        # are enabled in the resulting configuration, and this is kind of surprising behaviour.
+        nix.settings.experimental-features = lib.mkDefault [
+          "nix-command"
+          "flakes"
+        ];
       })
     ]
   );
