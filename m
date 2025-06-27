From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] XML::SAX: fix cross-compilation
Date: Fri, 27 Jun 2025 03:01:50 +0000
Message-ID: <419834.rc2170621067@nixpkgs.nixlore.dev>
In-Reply-To: <419834.rc2166446489@nixpkgs.nixlore.dev>
References: <419834@nixpkgs.nixlore.dev> <419834.rc2166446489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419834#discussion_r2170621067
X-GitHub-Login: uninsane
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

building the package as you have here, and the version SFrijters suggests, they look to be pretty much identical. you can use `diff -Naur /nix/store/$hash1-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu /nix/store/$hash2-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu` to get a sense of how minor or major the differences are.

I'd suggest applying SFrijters' change, but either should work.
