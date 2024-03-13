From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotosocial: 0.14.1 -> 0.14.2
Date: Wed, 13 Mar 2024 02:10:53 +0000
Message-ID: <295199.rc1522383558@nixpkgs.nixlore.dev>
In-Reply-To: <295199.rc1522114504@nixpkgs.nixlore.dev>
References: <295199@nixpkgs.nixlore.dev> <295199.rc1522114504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295199#discussion_r1522383558
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/gotosocial.nix b/nixos/tests/web-apps/gotosocial.nix
> @@ -1,7 +1,7 @@
> -{ lib, ... }:
> +{ pkgs, lib, ... }:

@drupol I think I'm going to roll this test back. `gotosocial` isn't bound / passed into this function. I'm not sure this test has high value anyways: it feels like a bit of a smell to pass in `pkgs` to this test function.

```
error:
       … while evaluating the attribute 'drvPath'

         at /nix/store/k427qnlyr0ibh3qdc16zncxz1lxry5z7-source/lib/customisation.nix:268:7:

          267|     in commonAttrs // {
          268|       drvPath = assert condition; drv.drvPath;
             |       ^
          269|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'gotosocial' missing

       at /nix/store/k427qnlyr0ibh3qdc16zncxz1lxry5z7-source/lib/modules.nix:508:28:

          507|         builtins.addErrorContext (context name)
          508|           (args.${name} or config._module.args.${name})
             |                            ^
          509|       ) (lib.functionArgs f);
```
