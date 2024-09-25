From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Wed, 25 Sep 2024 14:39:35 +0000
Message-ID: <331011.rc1775366314@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1774767545@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1774767545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1775366314
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/arocc/package.nix b/pkgs/development/compilers/arocc/package.nix
> @@ -13,13 +13,23 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ zig.hook ];
>  
> +  outputs = [
> +    "out"
> +    "lib"
> +  ];

I forget where exactly, I think it's either with stdenv or the CC wrapper which is expecting a lib output in the CC.
