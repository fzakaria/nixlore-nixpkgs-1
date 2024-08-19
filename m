From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/qtile: test extraPackages and qtile-extras
Date: Mon, 19 Aug 2024 23:16:51 +0000
Message-ID: <316208.rc1722498444@nixpkgs.nixlore.dev>
In-Reply-To: <316208.patch.78b1309ad436@nixpkgs.nixlore.dev>
References: <316208@nixpkgs.nixlore.dev> <316208.patch.78b1309ad436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316208#discussion_r1722498444
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qtile/default.nix b/nixos/tests/qtile/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  };
> +
> +  nodes.machine = { pkgs, lib, ... }: let
> +    # We create a custom Qtile configuration file that adds a widget from
> +    # qtile-extras to the bar. This ensure that the qtile-extras package
> +    # also works, and that extraPackages behave as expected.
> +
> +    config = { stdenvNoCC, fetchurl }:

```suggestion
    config-deriv = pkgs.callPackage ({ stdenvNoCC, fetchurl }:
```
