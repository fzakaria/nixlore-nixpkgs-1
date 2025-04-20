From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docbook2x: fix strictDeps
Date: Sun, 20 Apr 2025 11:05:03 +0000
Message-ID: <358347.rc2051696908@nixpkgs.nixlore.dev>
In-Reply-To: <358347.rc2051523047@nixpkgs.nixlore.dev>
References: <358347@nixpkgs.nixlore.dev> <358347.rc2051523047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358347#discussion_r2051696908
X-GitHub-Login: ofalvai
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

Ooops, sorry, and thank you for spotting this. Fix: https://github.com/NixOS/nixpkgs/pull/400315
