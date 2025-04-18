From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-library-desktop: init at 3.1.0
Date: Fri, 18 Apr 2025 17:01:30 +0000
Message-ID: <399610.rc2050875836@nixpkgs.nixlore.dev>
In-Reply-To: <399610.rc2050871189@nixpkgs.nixlore.dev>
References: <399610@nixpkgs.nixlore.dev> <399610.rc2050871189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399610#discussion_r2050875836
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlibrary-desktop/package.nix b/pkgs/by-name/zl/zlibrary-desktop/package.nix
> @@ -0,0 +1,198 @@
> [...]
> +  libudev-zero,
> +  pciutils,
> +  libGLX,
> +  zstd,
> +}:
> +
> +let
> +  stdenv = stdenvNoCC;

Because I am lazy to write `NoCC` every time? I am thinking of possible future packaging on darwin, which would need `stdenv.hostPlatform` etc., making it worth abbreviating this `NoCC`. Also in case we need cc in the future, it would be easier to change that.
