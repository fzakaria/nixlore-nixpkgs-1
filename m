From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpv: 0.37.0 -> 0.38.0
Date: Wed, 22 May 2024 19:16:50 +0000
Message-ID: <304349.rc1610527473@nixpkgs.nixlore.dev>
In-Reply-To: <304349.patch.411126e1250f@nixpkgs.nixlore.dev>
References: <304349@nixpkgs.nixlore.dev> <304349.patch.411126e1250f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304349#discussion_r1610527473
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33034,15 +33034,14 @@ with pkgs;
> [...]
>    };
>  
> -  shaka-packager = callPackage ../applications/video/shaka-packager { };
> +  # Wrap avoiding rebuild
> +  mpv = mpv-unwrapped.wrapper { mpv = mpv-unwrapped; };
>  
> -  # Wraps without triggering a rebuild
> -  wrapMpv = callPackage ../applications/video/mpv/wrapper.nix { };

Removal of wrapMpv breaks `pkgs/by-name/sv/svp/mvp.nix`

```
       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "wrapMpv" at /home/scrumplex/.cache/nixpkgs-review/pr-304349/nixpkgs/pkgs/by-name/sv/svp/mpv.nix:3'
```
