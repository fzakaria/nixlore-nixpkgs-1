From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: don't use special treatment for more package sets
Date: Tue, 05 Aug 2025 19:17:38 +0000
Message-ID: <405039.rc2255134831@nixpkgs.nixlore.dev>
In-Reply-To: <405039.rc2251887743@nixpkgs.nixlore.dev>
References: <405039@nixpkgs.nixlore.dev> <405039.rc2251887743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405039#discussion_r2255134831
X-GitHub-Login: emilazy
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

> So, this change results in the following:
> 
> * `darwin.xcode.aarch64-linux` and `darwin.xcode.x86_64-linux` are added as new packages

Huh. Shouldn’t those be marked as `unfree`? Or does that filtering happen after this stage?

Moving the `recurseForDerivations` sounds sensible to me.
