From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr2: fixed darwin build
Date: Tue, 21 May 2024 21:14:08 +0000
Message-ID: <313373.rc1608958507@nixpkgs.nixlore.dev>
In-Reply-To: <313373.patch.f0def9168369@nixpkgs.nixlore.dev>
References: <313373@nixpkgs.nixlore.dev> <313373.patch.f0def9168369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313373#discussion_r1608958507
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/antlr/2.7.7.nix b/pkgs/development/tools/parsing/antlr/2.7.7.nix
> @@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
>    patches = [ ./2.7.7-fixes.patch ];
>    buildInputs = [ jdk ];
>  
> +  CXXFLAGS = lib.optionalString stdenv.isDarwin "-D_LIBCPP_ENABLE_CXX17_REMOVED_UNARY_BINARY_FUNCTION";

I'm guessing this condition should actually be `stdenv.cc.libcxx != null` - this should fix it should anyone want to build it using clang/libcxx on a non-darwin platform.
