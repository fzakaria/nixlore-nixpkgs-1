From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta.nix: Add package warnings
Date: Fri, 30 Aug 2024 07:03:20 +0000
Message-ID: <338267.rc1738066794@nixpkgs.nixlore.dev>
In-Reply-To: <338267.rc1737464879@nixpkgs.nixlore.dev>
References: <338267@nixpkgs.nixlore.dev> <338267.rc1737464879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338267#discussion_r1738066794
X-GitHub-Login: AkechiShiro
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

I believe I kept the change from the PR that you made, marking this as resolved
