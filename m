From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aacgain: Use vendored version of `faad2`
Date: Thu, 21 Dec 2023 06:16:44 +0000
Message-ID: <274745.rc1433585936@nixpkgs.nixlore.dev>
In-Reply-To: <274745.rc1428975955@nixpkgs.nixlore.dev>
References: <274745@nixpkgs.nixlore.dev> <274745.rc1428975955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274745#discussion_r1433585936
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aacgain/default.nix b/pkgs/applications/audio/aacgain/default.nix
> @@ -1,27 +1,26 @@
> [...]
>      rev = version;
> -    sha256 = "sha256-9Y23Zh7q3oB4ha17Fpm1Hu2+wtQOA1llj6WDUAO2ARU=";
> +    hash = "sha256-842+ueBSrTRs/e14d2LUd+uFi2qgJOYv+dswpC0lgIo=";
>    };
>  
>    postPatch = ''
> -    cp -R ${faad2.src}/* 3rdparty/faad2
> +    rm -rf 3rdparty/mp4v2/*

FWIW: i did add the patches needed to build with the updated faad2 package https://github.com/NixOS/nixpkgs/compare/master...a-n-n-a-l-e-e:nixpkgs:aacgain-updated-libs but it seemed like an unnecessary maintenance burden with zero upside as the libs must be statically linked so aacgain can use interfaces that are not exported in the shared libs.
