From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docbook2x: fix strictDeps
Date: Thu, 12 Jun 2025 16:28:46 +0000
Message-ID: <358347.rc2143182180@nixpkgs.nixlore.dev>
In-Reply-To: <358347.rc2051523047@nixpkgs.nixlore.dev>
References: <358347@nixpkgs.nixlore.dev> <358347.rc2051523047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358347#discussion_r2143182180
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docbook2x/package.nix b/pkgs/by-name/do/docbook2x/package.nix
> @@ -16,8 +16,9 @@ stdenv.mkDerivation rec {
>    # writes its output to stdout instead of creating a file.
>    patches = [ ./db2x_texixml-to-stdout.patch ];
>  
> -  nativeBuildInputs = [ makeWrapper perlPackages.perl texinfo libxslt ];
> -  buildInputs = [ groff libxml2 opensp libiconv iconv bash ]
> +  strictDpes = true;

this package doesn't work correctly under strictDeps, see #412735. the issue is that `configure.ac` does a few `AC_PATH_PROG` for sgml2xml, sx and osx and embeds these paths into the code (so really this should be `AC_PATH_TOOL` as these are host deps).

this breaks with strictDeps since buildInputs are no longer in PATH. I'm not good at autotools, do you if there's any agreed on way in nixpkgs to package things that make use of `AC_PATH_TOOL` and friends?
