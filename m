From: "ihaveamac" <ihaveamac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hactool: fix windows cross-compilation
Date: Sat, 11 Jan 2025 01:48:46 +0000
Message-ID: <372773.rc1911797358@nixpkgs.nixlore.dev>
In-Reply-To: <372773.rc1911794693@nixpkgs.nixlore.dev>
References: <372773@nixpkgs.nixlore.dev> <372773.rc1911794693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372773#discussion_r1911797358
X-GitHub-Login: ihaveamac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hactool/package.nix b/pkgs/by-name/ha/hactool/package.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    installPhase = ''
> -    install -D hactool $out/bin/hactool
> +    install -D hactool${stdenv.targetPlatform.extensions.executable} $out/bin/hactool${stdenv.targetPlatform.extensions.executable}

Thanks, I guess I misunderstood the difference with host and target.
