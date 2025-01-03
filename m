From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: fix build with gcc14
Date: Fri, 03 Jan 2025 14:38:07 +0000
Message-ID: <370260.rc1901844758@nixpkgs.nixlore.dev>
In-Reply-To: <370260.patch.33d9405f9d42@nixpkgs.nixlore.dev>
References: <370260@nixpkgs.nixlore.dev> <370260.patch.33d9405f9d42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370260#discussion_r1901844758
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/optar/package.nix b/pkgs/by-name/op/optar/package.nix
> @@ -31,11 +31,17 @@ stdenv.mkDerivation {
>      mkdir -p $out/bin
>    '';
>  
> +  # gcc14 is more strict
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    "-Wno-error=implicit-int"
> +  ];

Let’s apply a proper fix instead; [this AUR comment](https://aur.archlinux.org/packages/optar#comment-991174) has a patch.
