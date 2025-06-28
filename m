From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] XML::SAX: fix cross-compilation
Date: Sat, 28 Jun 2025 12:09:23 +0000
Message-ID: <419834.rc2173224721@nixpkgs.nixlore.dev>
In-Reply-To: <419834.rc2166446489@nixpkgs.nixlore.dev>
References: <419834@nixpkgs.nixlore.dev> <419834.rc2166446489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419834#discussion_r2173224721
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -38660,8 +38660,9 @@ with self;
>        XMLNamespaceSupport
>        XMLSAXBase
>      ];
> -    postInstall = ''
> -      perl -MXML::SAX -e "XML::SAX->add_parser(q(XML::SAX::PurePerl))->save_parsers()"
> +    postPatch = ''
> +      substituteInPlace Makefile.PL \
> +        --replace-fail "\$(PERL)" "${stdenv.hostPlatform.emulator buildPackages} ${perl}/bin/perl"

Fixed.
