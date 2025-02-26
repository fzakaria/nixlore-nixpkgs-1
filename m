From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi-unwrapped: 25.2.11 -> 25.2.26
Date: Wed, 26 Feb 2025 22:40:01 +0000
Message-ID: <385283.c2686370198@nixpkgs.nixlore.dev>
In-Reply-To: <385283@nixpkgs.nixlore.dev>
References: <385283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385283#issuecomment-2686370198
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can one just run that or do we have to wait for the bot?

One can run `nix run nixpkgs#nix-update -- yazi-unwrapped -u`, but it actually seems like the update script is running into a bit of a jam at the moment.

Update script error
Crashing on this part:
```
++ nix-prefetch '{ sha256 }: (import /Users/uncenter/Dev/Forks/nixpkgs {}).yazi-unwrapped.cargoDeps.overrideAttrs (_: { outputHash = sha256; })'
error:
       … while calling the 'zipAttrsWith' builtin
         at /nix/store/4yng3wz3ri8q2g64aysa72j1n3dsa0i2-source/lib/attrsets.nix:1578:8:
         1577|       );
         1578|     in f [] [rhs lhs];
             |        ^
         1579|

       … while evaluating a branch condition
         at /nix/store/4yng3wz3ri8q2g64aysa72j1n3dsa0i2-source/lib/attrsets.nix:1352:5:
         1351|     as:
         1352|     if cond then as else {};
             |     ^
         1353|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a set but found null: null
+ cargoHash=
```
Last time the update script was updated was before `useFetchCargoVendor` was enabled, maybe that is messing with it?
