From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr2: fixed darwin build
Date: Wed, 22 May 2024 12:31:11 +0000
Message-ID: <313373.rc1609864980@nixpkgs.nixlore.dev>
In-Reply-To: <313373.rc1608958507@nixpkgs.nixlore.dev>
References: <313373@nixpkgs.nixlore.dev> <313373.rc1608958507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313373#discussion_r1609864980
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/antlr/2.7.7.nix b/pkgs/development/tools/parsing/antlr/2.7.7.nix
> @@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
>    patches = [ ./2.7.7-fixes.patch ];
>    buildInputs = [ jdk ];
>  
> +  CXXFLAGS = lib.optionalString stdenv.isDarwin "-D_LIBCPP_ENABLE_CXX17_REMOVED_UNARY_BINARY_FUNCTION";

I'm not super sure about that, but please open a PR if necessary.
