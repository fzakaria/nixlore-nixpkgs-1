From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta.nix: Add package warnings
Date: Thu, 05 Sep 2024 11:28:46 +0000
Message-ID: <338267.rc1745293759@nixpkgs.nixlore.dev>
In-Reply-To: <338267.rc1744672101@nixpkgs.nixlore.dev>
References: <338267@nixpkgs.nixlore.dev> <338267.rc1744672101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338267#discussion_r1745293759
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -372,7 +444,56 @@ let
> [...]
> -  checkMeta = meta: optionals config.checkMeta (concatMap (attr: checkMetaAttr attr meta.${attr}) (attrNames meta));
> +  checkMeta = meta: optionals config.checkMeta (concatMap (attr: checkMetaAttr attr meta.${attr}) (attrNames meta)
> +
> +    # Extended checks for problems, as they do not fit the module system
> +    ++ lib.optionals (meta ? problems) (
> +
> +      # Check problem kinds are correct
> +      lib.pipe meta.problems [

What could be used to have better performance whilst keeping the same or similar functionality ?
