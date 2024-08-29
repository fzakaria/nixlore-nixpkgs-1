From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta.nix: Add package warnings
Date: Thu, 29 Aug 2024 23:18:16 +0000
Message-ID: <338267.rc1737464879@nixpkgs.nixlore.dev>
In-Reply-To: <338267.patch.1af96feded78@nixpkgs.nixlore.dev>
References: <338267@nixpkgs.nixlore.dev> <338267.patch.1af96feded78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338267#discussion_r1737464879
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -312,17 +379,84 @@ let
>      badPlatforms = platforms;
>    };
>  
> -  checkMetaAttr = k: v:
> -    if metaTypes?${k} then
> -      if typeCheck metaTypes.${k} v then
> +  # Type of a meta.problems.* value
> +  problemTypes = with lib.types; {

Module system types are not performant enough. This will have a significant impact on performance.
See https://github.com/NixOS/nixpkgs/pull/273935 for the work I did to bring performance to acceptable levels.
