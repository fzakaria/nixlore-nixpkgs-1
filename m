From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regripper: init at unstable-2023-07-23
Date: Wed, 03 Jan 2024 12:27:16 +0000
Message-ID: <278373.rc1440396837@nixpkgs.nixlore.dev>
In-Reply-To: <278373.rc1440382365@nixpkgs.nixlore.dev>
References: <278373@nixpkgs.nixlore.dev> <278373.rc1440382365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278373#discussion_r1440396837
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

They're generally set in https://github.com/NixOS/nixpkgs/blob/97f2135e6a6a3b85e323e3ede61fb9cec134ba93/pkgs/development/perl-modules/generic/builder.sh#L26 but in this case of a plain pure-Perl module, it makes little to no sense to override (as they'll be unset/exported by upstream ExtUtils::MakeMaker anyway,) and we also try to use `site` rather than `vendor` [installprefix](https://metacpan.org/dist/perl/view/INSTALL#installprefix).
