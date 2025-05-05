From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcgroup: fix static build
Date: Mon, 05 May 2025 18:08:03 +0000
Message-ID: <404243.rc2073931423@nixpkgs.nixlore.dev>
In-Reply-To: <404243.patch.deb0b2908f17@nixpkgs.nixlore.dev>
References: <404243@nixpkgs.nixlore.dev> <404243.patch.deb0b2908f17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404243#discussion_r2073931423
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcgroup/package.nix b/pkgs/by-name/li/libcgroup/package.nix
> @@ -21,15 +23,30 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  configureFlags =
> +    [
> +      (lib.enableFeature enableSystemd "systemd")
> +    ]
> +    # implicit declaration of function 'rpl_malloc', ; did you mean 'realloc'
> +    #
> +    # It looks like in case of cross-compilation, autoconf assumes that malloc of the

Shouldn't this be a broader check that also catches other cross-compilation methods?
