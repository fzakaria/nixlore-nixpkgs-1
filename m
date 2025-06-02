From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lttng-ust: 2.13.8 -> 2.13.9, modernize
Date: Mon, 02 Jun 2025 20:46:37 +0000
Message-ID: <413294.rc2122124113@nixpkgs.nixlore.dev>
In-Reply-To: <413294.patch.a24c1126ea54@nixpkgs.nixlore.dev>
References: <413294@nixpkgs.nixlore.dev> <413294.patch.a24c1126ea54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413294#discussion_r2122124113
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/lttng-ust/package.nix b/pkgs/by-name/lt/lttng-ust/package.nix
> @@ -19,13 +19,13 @@
> [...]
>    pname = "lttng-ust";
> -  version = "2.13.8";
> +  version = "2.13.9";
>  
>    src = fetchurl {
> -    url = "https://lttng.org/files/lttng-ust/${pname}-${version}.tar.bz2";
> -    sha256 = "sha256-1O+Y2rmjetT1JMyv39UK9PJmA5tSjdWvq8545JAk2Tc=";
> +    url = "https://lttng.org/files/lttng-ust/lttng-ust-${finalAttrs.version}.tar.bz2";

nit: it might make sense to use the [github repo](https://github.com/lttng/lttng-ust) instead, then we could also add `nix-update-script` (with a regex to skip release candidates and only do stable releases). `lttng-ust` is late enough for `fetchFromGithub` to be available.
