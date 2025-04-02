From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix reproducibility issues
Date: Wed, 02 Apr 2025 08:29:00 +0000
Message-ID: <393724.rc2024335037@nixpkgs.nixlore.dev>
In-Reply-To: <393724.rc2024333155@nixpkgs.nixlore.dev>
References: <393724@nixpkgs.nixlore.dev> <393724.rc2024333155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393724#discussion_r2024335037
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -16,9 +19,11 @@ stdenv.mkDerivation rec {
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/jemalloc/jemalloc/releases/download/${version}/${pname}-${version}.tar.bz2";
> -    sha256 = "sha256-LbgtHnEZ3z5xt2QCGbbf6EeJvAU3mDw7esT3GJrs/qo=";
> +  src = fetchFromGitHub {
> +    owner = "jemalloc";
> +    repo = "jemalloc";
> +    rev = version;
> +    sha256 = "sha256-bb0OhZVXyvN+hf9BpPSykn5cGm87a0C+Y/iXKt9wTSs=";

Indeed, I missed that.
