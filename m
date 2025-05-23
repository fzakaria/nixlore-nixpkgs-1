From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcgroup: fix static build
Date: Fri, 23 May 2025 15:51:10 +0000
Message-ID: <404243.rc2104882483@nixpkgs.nixlore.dev>
In-Reply-To: <404243.rc2103717423@nixpkgs.nixlore.dev>
References: <404243@nixpkgs.nixlore.dev> <404243.rc2103717423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404243#discussion_r2104882483
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcgroup/package.nix b/pkgs/by-name/li/libcgroup/package.nix
> @@ -21,15 +23,30 @@ stdenv.mkDerivation rec {
> [...]
> +    [
> +      (lib.enableFeature enableSystemd "systemd")
> +    ]
> +    # implicit declaration of function 'rpl_malloc', ; did you mean 'realloc'
> +    #
> +    # It looks like in case of cross-compilation, autoconf assumes that malloc of the
> +    # target platform is broken.
> +    ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [

https://github.com/NixOS/nixpkgs/blob/master/lib/systems/default.nix#L30-L43

This is still wrong in a lot of places, but we are trying to correct them
