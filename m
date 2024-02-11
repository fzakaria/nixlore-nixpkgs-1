From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.envvars: init
Date: Sun, 11 Feb 2024 17:39:31 +0000
Message-ID: <287633.rc1485634832@nixpkgs.nixlore.dev>
In-Reply-To: <287633.patch.2424bb7de8ef@nixpkgs.nixlore.dev>
References: <287633@nixpkgs.nixlore.dev> <287633.patch.2424bb7de8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287633#discussion_r1485634832
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -473,4 +473,56 @@ rec {
> [...]
> +      mkUnescaped = value: {
> +        _type = "unescaped";
> +        inherit value;
> +      };
> +    };
> +
> +    generate = name: value: let
> +      valueToString = v: let

Could you move `valueToString` to `lib/cli.nix`? (and rename it)
It is a pure function (no derivations) so it kind of belongs there, and some contributors would expect to find it there, and may not find this code.
