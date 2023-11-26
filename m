From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayfx: wrap like sway
Date: Sun, 26 Nov 2023 06:50:10 +0000
Message-ID: <270013.c1826668194@nixpkgs.nixlore.dev>
In-Reply-To: <270013@nixpkgs.nixlore.dev>
References: <270013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270013#issuecomment-1826668194
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` says this change broke my system instantiation as:

```
nix-instantiate nixos -A system
error:
       … while calling the 'head' builtin

         at /tmp/np/nixpkgs/lib/attrsets.nix:850:11:

          849|         || pred here (elemAt values 1) (head values) then
          850|           head values
             |           ^
          851|         else

       … while evaluating the attribute 'value'

         at /tmp/np/nixpkgs/lib/modules.nix:807:9:

          806|     in warnDeprecation opt //
          807|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          808|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'override' missing

       at /tmp/np/nixpkgs/nixos/modules/programs/wayland/sway.nix:29:24:

           28|
           29|   defaultSwayPackage = pkgs.sway.override {
             |                        ^
           30|     extraSessionCommands = cfg.extraSessionCommands;
```

Possibly because it turned `sway` from derivation into a lambda.
