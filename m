From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regripper: init at unstable-2023-07-23
Date: Wed, 03 Jan 2024 12:10:59 +0000
Message-ID: <278373.rc1440382365@nixpkgs.nixlore.dev>
In-Reply-To: <278373.r1801878107@nixpkgs.nixlore.dev>
References: <278373@nixpkgs.nixlore.dev> <278373.r1801878107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278373#discussion_r1440382365
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Parse-Win32Registry/default.nix b/pkgs/development/perl-modules/Parse-Win32Registry/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      MODULEBUILDRC=/dev/null
> +  '';
> +
> +  preInstall = ''
> +    unset INSTALLDIRS DESTDIR PERL5LIB PERL_MM_OPT PERL_LOCAL_LIB_ROOT
> +  '';
> +
> +  enableParallelBuilding = true;

As this seems to be a standard Perl distribution with no other dependency than Perl itself (judging from the [Makefile.PL](https://metacpan.org/release/JMACFARLA/Parse-Win32Registry-1.1/source/Makefile.PL),) would the `buildPerlPackage` defaults be feasible and thus not need any of these overrides?
