From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Mon, 10 Jun 2024 01:40:45 +0000
Message-ID: <317772.rc1632486286@nixpkgs.nixlore.dev>
In-Reply-To: <317772.rc1632475729@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.rc1632475729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1632486286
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

Ohh, we can do this to keep `nix build .#htmlDocs.nixpkgsManual` working:

```nix
      packages = forAllSystems (system: {
        htmlDocs = {
          nixpkgsManual = jobs.${system}.manual;
          nixosManual = (import ./nixos/release-small.nix {
            nixpkgs = self;
          }).nixos.manual.${system};
        };
      });
```

Oh and make the `release-small.nix` import a variable like `jobs`, so that it doesn't have to be evaluated multiple times.
