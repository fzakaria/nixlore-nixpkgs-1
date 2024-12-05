From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit{,hub}: add tag argument
Date: Thu, 05 Dec 2024 15:39:26 +0000
Message-ID: <355973.rc1871610149@nixpkgs.nixlore.dev>
In-Reply-To: <355973.rc1870229754@nixpkgs.nixlore.dev>
References: <355973@nixpkgs.nixlore.dev> <355973.rc1870229754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355973#discussion_r1871610149
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -11,11 +14,16 @@ lib.makeOverridable (
> [...]
>  
>    position = (if args.meta.description or null != null
>      then builtins.unsafeGetAttrPos "description" args.meta
> -    else builtins.unsafeGetAttrPos "rev" args
> +    else if tag != null then
> +      builtins.unsafeGetAttrPos "tag" args
> +    else
> +      builtins.unsafeGetAttrPos "rev" args

Separate PR; this one is going in!
