From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdc: 11.4.0 -> 13.2.0, bootstrap from gdc11
Date: Thu, 09 Nov 2023 06:21:19 +0000
Message-ID: <261947.rc1387535547@nixpkgs.nixlore.dev>
In-Reply-To: <261947.patch.d78769520db7@nixpkgs.nixlore.dev>
References: <261947@nixpkgs.nixlore.dev> <261947.patch.d78769520db7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261947#discussion_r1387535547
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16245,15 +16245,57 @@ with pkgs;
> [...]
> +         && stdenv.buildPlatform == stdenv.hostPlatform
> +         && stdenv.buildPlatform.isDarwin
> +         && stdenv.buildPlatform.isx86_64
> +      then overrideCC stdenv gdc11
> +      else stdenv;
> +  } // {
> +    # GDC doesn't support aarch64-darwin yet
> +    meta.broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;

This doesn't belong in `all-packges.nix`.  Please move it into `pkgs/development/compilers/gcc`, and please express it using conditionals instead of copy-paste-tweak.
