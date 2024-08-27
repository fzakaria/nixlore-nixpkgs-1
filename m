From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc910.haskell-language-server: fix package
Date: Tue, 27 Aug 2024 14:25:01 +0000
Message-ID: <337720.rc1732964062@nixpkgs.nixlore.dev>
In-Reply-To: <337720.rc1732933795@nixpkgs.nixlore.dev>
References: <337720@nixpkgs.nixlore.dev> <337720.rc1732933795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337720#discussion_r1732964062
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
> @@ -120,4 +123,8 @@ self: super: {
>    lukko_0_1_2 = dontCheck super.lukko_0_1_2; # doesn't compile with tasty ==1.4.*
>    resolv = dontCheck super.resolv; # doesn't compile with filepath ==1.5.*
>    primitive-unlifted = dontCheck super.primitive-unlifted; # doesn't compile with primitive ==0.9.*
> +
> +  haskell-language-server = disableCabalFlag "retrie" (disableCabalFlag "hlint" (disableCabalFlag "stylishhaskel" (super.haskell-language-server.override {stylish-haskell = null;retrie = null;apply-refact=null;hlint = null;})));

Well, I personally use lib.pipe as soon as I hit 2 functions, but sure.
