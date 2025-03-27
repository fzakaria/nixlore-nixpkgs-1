From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix withCFlags
Date: Thu, 27 Mar 2025 07:29:10 +0000
Message-ID: <393458.rc2015823868@nixpkgs.nixlore.dev>
In-Reply-To: <393458.patch.a6cdefc9c738@nixpkgs.nixlore.dev>
References: <393458@nixpkgs.nixlore.dev> <393458.patch.a6cdefc9c738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393458#discussion_r2015823868
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -312,9 +312,22 @@ rec {
> [...]
> +            else if (args ? env && args.env ? NIX_CFLAGS_COMPILE && builtins.isString args.env.NIX_CFLAGS_COMPILE) then
> +              { env.NIX_CFLAGS_COMPILE = args.env.NIX_CFLAGS_COMPILE + " ${toString compilerFlags}"; }
> +            else if (args ? NIX_CFLAGS_COMPILE && builtins.isList args.NIX_CFLAGS_COMPILE) then
> +              { NIX_CFLAGS_COMPILE = args.NIX_CFLAGS_COMPILE ++ compilerFlags; }
> +            else if (args ? NIX_CFLAGS_COMPILE && builtins.isString args.NIX_CFLAGS_COMPILE) then
> +              { NIX_CFLAGS_COMPILE = args.NIX_CFLAGS_COMPILE + " ${toString compilerFlags}"; }
> +            else
> +              { };

The last `else`, i.e. the case that `NIX_CFLAGS_COMPILE` has not been set in either `args.env` or `env` - will not work anymore with `withCFlags` now, right? IIUC, it did before.
