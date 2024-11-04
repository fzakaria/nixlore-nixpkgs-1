From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Emacs: use --replace-warn instead of deprecated --replace
Date: Mon, 04 Nov 2024 17:35:44 +0000
Message-ID: <341656.rc1828123257@nixpkgs.nixlore.dev>
In-Reply-To: <341656.patch.da006946a927@nixpkgs.nixlore.dev>
References: <341656@nixpkgs.nixlore.dev> <341656.patch.da006946a927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341656#discussion_r1828123257
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -185,20 +185,20 @@ mkDerivation (finalAttrs: {
> [...]
> +    ''
>        for makefile_in in $(find . -name Makefile.in -print); do
> -        substituteInPlace $makefile_in --replace /bin/pwd pwd
> +        substituteInPlace $makefile_in --replace-fail /bin/pwd pwd
>        done
>      ''
> -
> -    ""

nit(non-blocking): removing this empty string is not part of `use --replace-fail`.
