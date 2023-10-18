From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid Two Sets of systemd Binaries in System Closure
Date: Wed, 18 Oct 2023 17:48:23 +0000
Message-ID: <261798.rc1364295921@nixpkgs.nixlore.dev>
In-Reply-To: <261798.rc1363885623@nixpkgs.nixlore.dev>
References: <261798@nixpkgs.nixlore.dev> <261798.rc1363885623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261798#discussion_r1364295921
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -435,7 +437,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optional withUkify (python3Packages.python.withPackages (ps: with ps; [ pefile ]))
>    ;
>  
> -  #dontAddPrefix = true;
> +  mesonBuildType = "release";

The default is 'plain'. I wonder whether we should change it.
