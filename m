From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rubyPackages.{curses,gtk3,hpricot,iconv,libxml-ruby}: fix package build failures
Date: Fri, 26 Jul 2024 04:49:47 +0000
Message-ID: <330053.rc1692508468@nixpkgs.nixlore.dev>
In-Reply-To: <330053.rc1692493573@nixpkgs.nixlore.dev>
References: <330053@nixpkgs.nixlore.dev> <330053.rc1692493573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330053#discussion_r1692508468
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -447,9 +457,20 @@ in
>      buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
>    };
>  
> +  hpricot = attrs: {
> +    dontBuild = false;
> +    patches = [
> +      # Fix incompatible function pointer conversion errors with clang 16
> +      ./hpricot-fix-incompatible-function-pointer-conversion.patch

looks like published gem is just binaries  https://my.diffend.io/gems/ejson/1.3.1/1.4.1

so yes its written in go now :-) :cactus:
