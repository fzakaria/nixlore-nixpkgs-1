From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmus: 2.10.0-unstable-2023-11-05 -> 2.11.0, add sndioSupport feature flag
Date: Sun, 02 Jun 2024 15:14:43 +0000
Message-ID: <299621.rc1623481085@nixpkgs.nixlore.dev>
In-Reply-To: <299621.r2092395123@nixpkgs.nixlore.dev>
References: <299621@nixpkgs.nixlore.dev> <299621.r2092395123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299621#discussion_r1623481085
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30109,7 +30109,7 @@ with pkgs;
>  
>    cmctl = callPackage ../applications/networking/cluster/cmctl { };
>  
> -  cmus = callPackage ../applications/audio/cmus {
> +  cmus = callPackage ../by-name/cm/cmus/package.nix {

Putting things into `by-name` and then still keeping this in `all-packages.nix` will import the derivation twice, wasting compute cycles and memory.
