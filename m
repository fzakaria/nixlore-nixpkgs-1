From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: don't use special treatment for more package sets
Date: Tue, 05 Aug 2025 09:01:23 +0000
Message-ID: <405039.rc2253635515@nixpkgs.nixlore.dev>
In-Reply-To: <405039.rc2251887743@nixpkgs.nixlore.dev>
References: <405039@nixpkgs.nixlore.dev> <405039.rc2251887743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405039#discussion_r2253635515
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -419,16 +417,8 @@ let
> [...]
> -        #rPackages = packagePlatforms pkgs.rPackages;
> +        # Fails CI in its current state
>          ocamlPackages = { };
> -        perlPackages = { };
> -
> -        darwin = packagePlatforms pkgs.darwin // {
> -          xcode = { };
> -        };

Interestingly, `darwin.recurseForDerivations` is only set when I evaluate on linux. When I evaluate on darwin, it's not set:

Linux:
```
nix-repl> darwin.recurseForDerivations
true
```

Darwin:
```
nix-repl> darwin.recurseForDerivations
error: attribute 'recurseForDerivations' missing
       at «string»:1:1:
            1| darwin.recurseForDerivations
```
