From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Mon, 10 Jun 2024 02:30:58 +0000
Message-ID: <317772.rc1632504102@nixpkgs.nixlore.dev>
In-Reply-To: <317772.rc1632475729@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.rc1632475729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1632504102
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -64,13 +67,13 @@
> [...]
>  
>        htmlDocs = {
> -        nixpkgsManual = jobs.manual;
> +        nixpkgsManual = builtins.mapAttrs (_: jobSet: jobSet.manual) jobs;
>          nixosManual = (import ./nixos/release-small.nix {
>            nixpkgs = self;
> -        }).nixos.manual.x86_64-linux;
> +        }).nixos.manual;

Just tried it and nope, I get an error (`error: expected a derivation`) so I don't think making `htmlDocs` inside of `packages` would be a good solution unless we remove the `htmlDocs` attribute set and just make it `packages.${system}.nix{pkgs,os}Manual`.
