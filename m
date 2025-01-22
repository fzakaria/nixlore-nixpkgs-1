From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] motif: fix and enable strictDeps, fix cross build
Date: Wed, 22 Jan 2025 11:29:29 +0000
Message-ID: <375381.rc1925163170@nixpkgs.nixlore.dev>
In-Reply-To: <375381.rc1923664659@nixpkgs.nixlore.dev>
References: <375381@nixpkgs.nixlore.dev> <375381.rc1923664659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375381#discussion_r1925163170
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/motif/package.nix b/pkgs/by-name/mo/motif/package.nix
> @@ -90,6 +99,11 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  # provide correct configure answers for cross builds
> +  configureFlags = [
> +    "ac_cv_func_setpgrp_void=yes"

Yeah that would actually be really nice to have in stdenv.  I think I've seen other distros do similar (Void Linux?).
