From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta.nix: Add package warnings
Date: Fri, 30 Aug 2024 07:55:35 +0000
Message-ID: <338267.rc1738147721@nixpkgs.nixlore.dev>
In-Reply-To: <338267.rc1737464879@nixpkgs.nixlore.dev>
References: <338267@nixpkgs.nixlore.dev> <338267.rc1737464879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338267#discussion_r1738147721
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

What I mean is that module system types shouldn't be used at all in meta checks. They're too slow.
This is going to result in a performance regression.
