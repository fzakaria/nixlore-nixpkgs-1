From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] XML::SAX: fix cross-compilation
Date: Wed, 25 Jun 2025 11:05:56 +0000
Message-ID: <419834.rc2166446489@nixpkgs.nixlore.dev>
In-Reply-To: <419834.patch.e850369989fb@nixpkgs.nixlore.dev>
References: <419834@nixpkgs.nixlore.dev> <419834.patch.e850369989fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419834#discussion_r2166446489
X-GitHub-Login: SFrijters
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

`        --replace-fail "\$(PERL)" "${lib.getExe buildPackages.perl}"` avoids the emulator and also fixes the build for me. Does it fully work for your use case (e.g. at runtime)?
