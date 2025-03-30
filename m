From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Sun, 30 Mar 2025 14:25:52 +0000
Message-ID: <394620.rc2020171905@nixpkgs.nixlore.dev>
In-Reply-To: <394620.rc2020167795@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev> <394620.rc2020167795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#discussion_r2020171905
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/judy/package.nix b/pkgs/by-name/ju/judy/package.nix
> @@ -17,14 +17,19 @@ stdenv.mkDerivation rec {
> [...]
>    # Let's wait for the upstream fix similar to https://sourceforge.net/p/judy/patches/4/
>    enableParallelBuilding = false;
>  
> +  # Set SOURCE_DATE_EPOCH for reproducibility
> +  preConfigure = ''
> +    export SOURCE_DATE_EPOCH=1
> +  '';
> +

Okay, thank you @NyCodeGHG 🙏
