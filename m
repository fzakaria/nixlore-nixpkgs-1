From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] julia.withPackages: Darwin support
Date: Sun, 01 Dec 2024 05:43:30 +0000
Message-ID: <360353.rc1864744717@nixpkgs.nixlore.dev>
In-Reply-To: <360353.rc1864268666@nixpkgs.nixlore.dev>
References: <360353@nixpkgs.nixlore.dev> <360353.rc1864268666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360353#discussion_r1864744717
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
> @@ -134,11 +134,16 @@ let
> [...]
>        "$out"
>    '';
>  
>    # Import the artifacts Nix to build Overrides.toml (IFD)
> -  artifacts = import artifactsNix { inherit lib fetchurl pkgs glibc stdenv; };
> +  artifacts = import artifactsNix ({
> +    inherit lib fetchurl pkgs stdenv;
> +  } // lib.optionalAttrs (!stdenv.targetPlatform.isDarwin) {

I sketched this change out here: https://github.com/codedownio/nixpkgs/commit/71ffeb6de65d9debaeef68072b077bfa0828f10e

I think this decreases the clarity overall, because this logic needs to be mirrored in `extract_artifacts.py`, where we decide to either do `patchelf` (on Linux) or something completely different (on macOS). IMO the more important distinction is indeed the OS and the linking scheme that implies.

This does raise the question of whether you can have a Linux machine where `hostplatform.libc` is not `"glibc"`? Can you have a whole system built on `musl` or something? I think `julia.withPackages` artifact fixups would fail badly on such a system at the moment anyways, so I'm not too inclined to worry about it. But up to you of course.
