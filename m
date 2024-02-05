From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: unstable-2023-11-27 -> 0-unstable-2024-02-01
Date: Mon, 05 Feb 2024 11:22:53 +0000
Message-ID: <285932.rc1478031572@nixpkgs.nixlore.dev>
In-Reply-To: <285932.rc1477667326@nixpkgs.nixlore.dev>
References: <285932@nixpkgs.nixlore.dev> <285932.rc1477667326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285932#discussion_r1478031572
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harec/package.nix b/pkgs/by-name/ha/harec/package.nix
> @@ -3,29 +3,33 @@
> [...]
>  let
>    # harec needs the dbgfile and dbgloc features implemented up to this commit.
>    # This can be dropped once 1.2 is released, for a possible release date see:
>    # https://lists.sr.ht/~mpu/qbe/%3CZPkmHE9KLohoEohE%40cloudsdale.the-delta.net.eu.org%3E
> -  qbe' = qbe.overrideAttrs (_old: {
> -    version = "1.1-unstable-2023-08-18";
> +  qbe' = qbe.overrideAttrs (old: {
> +    version = old.version + "-unstable-2024-01-12";

I get your point: I've changed this already thinking of dropping it when qbe gets updated to `1.2`, but, as you've pointed out, it looks like it will be updated with every qbe update. Going to change back to the hardcoded usage of `1.1`.
