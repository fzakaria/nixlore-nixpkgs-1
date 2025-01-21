From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] motif: fix and enable strictDeps, fix cross build
Date: Tue, 21 Jan 2025 13:59:55 +0000
Message-ID: <375381.rc1923780488@nixpkgs.nixlore.dev>
In-Reply-To: <375381.rc1923664659@nixpkgs.nixlore.dev>
References: <375381@nixpkgs.nixlore.dev> <375381.rc1923664659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375381#discussion_r1923780488
X-GitHub-Login: FliegendeWurst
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

Done :)

Makes me think we should have a catch-all list of guaranteed-correct configure flags... would speed ./configure up, and would have helped out during the GCC 14 update too. (Lots of old configure scripts use too minimal test programs, which tripped warnings-made-errors in GCC 14.)
