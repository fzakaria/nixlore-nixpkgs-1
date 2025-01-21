From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] motif: fix and enable strictDeps, fix cross build
Date: Tue, 21 Jan 2025 12:49:32 +0000
Message-ID: <375381.rc1923671649@nixpkgs.nixlore.dev>
In-Reply-To: <375381.rc1923664659@nixpkgs.nixlore.dev>
References: <375381@nixpkgs.nixlore.dev> <375381.rc1923664659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375381#discussion_r1923671649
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

Then I will make it conditional, and also fix the 5 other instances in nixpkgs.
