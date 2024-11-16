From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Emacs: use --replace-warn instead of deprecated --replace
Date: Sat, 16 Nov 2024 20:46:38 +0000
Message-ID: <341656.rc1845236639@nixpkgs.nixlore.dev>
In-Reply-To: <341656.rc1828120511@nixpkgs.nixlore.dev>
References: <341656@nixpkgs.nixlore.dev> <341656.rc1828120511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341656#discussion_r1845236639
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -185,20 +185,20 @@ mkDerivation (finalAttrs: {
> [...]
> -
> +        --replace-fail /usr/share/locale ${gettext}/share/locale
> +    ''
> +  ] ++ lib.optionals (lib.versionOlder version "29") [
> +    ''
>        for makefile_in in $(find . -name Makefile.in -print); do
> -        substituteInPlace $makefile_in --replace /bin/pwd pwd
> +        substituteInPlace $makefile_in --replace-fail /bin/pwd pwd

Solved.
