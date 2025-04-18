From: "div72" <div72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridcoin-research: add package options for `withGui` `withQrencode` `withUpnp`, and enable `doCheck`
Date: Fri, 18 Apr 2025 12:13:58 +0000
Message-ID: <386599.rc2050540349@nixpkgs.nixlore.dev>
In-Reply-To: <386599.patch.a8fce5e65320@nixpkgs.nixlore.dev>
References: <386599@nixpkgs.nixlore.dev> <386599.patch.a8fce5e65320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386599#discussion_r2050540349
X-GitHub-Login: div72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/gridcoin-research/default.nix b/pkgs/applications/blockchains/gridcoin-research/default.nix
> @@ -31,33 +35,49 @@ stdenv.mkDerivation rec {
> [...]
> -    "--with-gui=qt5"
> -    "--with-qt-bindir=${qtbase.dev}/bin:${qttools.dev}/bin"
> -    "--with-qrencode"
> -    "--with-boost-libdir=${boost.out}/lib"
> -  ];
> +  configureFlags =
> +    [
> +      "--with-qrencode"

Might also want to guard this with a `lib.optionals withQrencode`.
