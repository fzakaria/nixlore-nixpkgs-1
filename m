From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jasmin: make deterministic and clean up
Date: Thu, 04 Jan 2024 10:00:39 +0000
Message-ID: <278567.rc1441555770@nixpkgs.nixlore.dev>
In-Reply-To: <278567.patch.8aec5a205433@nixpkgs.nixlore.dev>
References: <278567@nixpkgs.nixlore.dev> <278567.patch.8aec5a205433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278567#discussion_r1441555770
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jasmin/default.nix b/pkgs/development/compilers/jasmin/default.nix
> @@ -1,44 +1,62 @@
> [...]
>    pname = "jasmin";
>    version = "2.4";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/jasmin/jasmin-${version}/jasmin-${version}.zip";
> -    sha256 = "17a41vr96glcdrdbk88805wwvv1r6w8wg7if23yhd0n6rrl0r8ga";
> +    url = "mirror://sourceforge/jasmin/jasmin-${finalAttrs.version}.zip";
> +    hash = "sha256-6qEMaM7Gggb9EC6exxE3OezNeQEIoblabow+k/IORJ0=";

Did you check that the shorter URL doesn't always redirect to the latest version? SF has some weird redirect rules and I was bitten by that #273585
