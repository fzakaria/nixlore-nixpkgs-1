From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Thu, 26 Sep 2024 15:47:26 +0000
Message-ID: <331011.rc1777350935@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1774767545@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1774767545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1777350935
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

Hmm, so just remove the fake output and we can fix those packages in a future PR?
