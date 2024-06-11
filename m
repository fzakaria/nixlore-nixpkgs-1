From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Tue, 11 Jun 2024 01:58:07 +0000
Message-ID: <317772.rc1634052172@nixpkgs.nixlore.dev>
In-Reply-To: <317772.rc1632475729@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.rc1632475729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1634052172
X-GitHub-Login: infinisil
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

Oh damn, sorry I apparently wasn't very careful when testing :sweat_smile:
