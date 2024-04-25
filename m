From: "gnubufferoverflows" <gnubufferoverflows@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible ghc-9.8.1 configuration error
Date: Thu, 25 Apr 2024 00:51:07 +0000
Message-ID: <277857.c2076113790@nixpkgs.nixlore.dev>
In-Reply-To: <277857@nixpkgs.nixlore.dev>
References: <277857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277857#issuecomment-2076113790
X-GitHub-Login: gnubufferoverflows
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What was the solution to this issue? Today I just ran into this error:
```
       … while calling the 'head' builtin

         at /nix/store/i4sacd54za62brl1kh6m4k3jv9lr6dpk-nixos-23.11.5648.44733514b72e/nixos/lib/attrsets.nix:922:11:

          921|         || pred here (elemAt values 1) (head values) then
          922|           head values
             |           ^
          923|         else

       … while evaluating the attribute 'value'

         at /nix/store/i4sacd54za62brl1kh6m4k3jv9lr6dpk-nixos-23.11.5648.44733514b72e/nixos/lib/modules.nix:807:9:

          806|     in warnDeprecation opt //
          807|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          808|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'anonymous lambda' called without required argument 'system-cxx-std-lib'

       at /nix/store/i4sacd54za62brl1kh6m4k3jv9lr6dpk-nixos-23.11.5648.44733514b72e/nixos/pkgs/development/haskell-modules/hackage-packages.nix:91590:6:

        91589|   "double-conversion" = callPackage
        91590|     ({ mkDerivation, base, bytestring, ghc-prim, HUnit
             |      ^
        91591|      , system-cxx-std-lib, test-framework, test-framework-hunit
```

I am also trying to install haskell-language-server for 9.8.1

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.5648.44733514b72e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
