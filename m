From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix lints `Arg to lib.optional is a list` `*Flags not a list`
Date: Thu, 29 Aug 2024 18:12:57 +0000
Message-ID: <337743.rc1736866071@nixpkgs.nixlore.dev>
In-Reply-To: <337743.rc1734947104@nixpkgs.nixlore.dev>
References: <337743@nixpkgs.nixlore.dev> <337743.rc1734947104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337743#discussion_r1736866071
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tcpdump/default.nix b/pkgs/tools/networking/tcpdump/default.nix
> @@ -13,13 +13,13 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = lib.optionals (stdenv.hostPlatform.isStatic) [ pkg-config ];
>  
>    nativeCheckInputs = [ perl ];
>  
>    buildInputs = [ libpcap ];
>  
> -  configureFlags = lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "ac_cv_linux_vers=2";
> +  configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ "ac_cv_linux_vers=2" ];

`*Flags not a list` applies
