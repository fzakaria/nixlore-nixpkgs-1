From: "meator" <meator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hxtools: fix shebangs
Date: Fri, 14 Feb 2025 16:27:57 +0000
Message-ID: <382023.rc1956418230@nixpkgs.nixlore.dev>
In-Reply-To: <382023.rc1956138490@nixpkgs.nixlore.dev>
References: <382023@nixpkgs.nixlore.dev> <382023.rc1956138490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382023#discussion_r1956418230
X-GitHub-Login: meator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hx/hxtools/package.nix b/pkgs/by-name/hx/hxtools/package.nix
> @@ -27,6 +29,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  preConfigure = ''
> +    # patchShebangs doesn't pick up smm/extract_dfqshared.pm by default, because
> +    # it is not executable in source tarball. This file is made executable during
> +    # the install process.
> +    chmod +x smm/extract_dfqshared.pm
> +    patchShebangs .
> +  '';
> +

I didn't know that it worked that way. My misplacement of `perl` in `nativeBuildInputs` has presumably prevented this phase from functioning correctly.
