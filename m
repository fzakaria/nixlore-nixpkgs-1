From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctagsWrapped: rewrite to use callPackage injection and be a derivation
Date: Thu, 28 Mar 2024 03:28:25 +0000
Message-ID: <299245.rc1542266570@nixpkgs.nixlore.dev>
In-Reply-To: <299245.rc1542222910@nixpkgs.nixlore.dev>
References: <299245@nixpkgs.nixlore.dev> <299245.rc1542222910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299245#discussion_r1542266570
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -14,9 +14,19 @@
> [...]
> -in
>  
> -with lib;
> +  inherit (lib)
> +    getDev
> +    getLib
> +    licenses
> +    maintainers

This is an artifact of my (maybe bone-headed) tool-driven refactor.

It:

1. Pulls out names if they're ever in a top-level `with`
2. Removes intermediate `with` statements that were identical to the top-level `with` (that's why the lower `with` is removed!)
3. Unifies use of that attrset with `inherit (a) thing`.

This is the number 1 thing that I've gotten feedback about in PRs like these, and I'm both tired of getting the feedback and tired of the feeling of leaving something undone when I don't apply these principles.

What would you recommend I do?
