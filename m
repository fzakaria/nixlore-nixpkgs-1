From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Emacs: use --replace-warn instead of deprecated --replace
Date: Mon, 04 Nov 2024 17:36:40 +0000
Message-ID: <341656.rc1828124335@nixpkgs.nixlore.dev>
In-Reply-To: <341656.patch.da006946a927@nixpkgs.nixlore.dev>
References: <341656@nixpkgs.nixlore.dev> <341656.patch.da006946a927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341656#discussion_r1828124335
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -185,20 +185,20 @@ mkDerivation (finalAttrs: {
> [...]
>  
>      ''
>        substituteInPlace lisp/international/mule-cmds.el \
> -        --replace /usr/share/locale ${gettext}/share/locale
> -
> +        --replace-fail /usr/share/locale ${gettext}/share/locale
> +    ''
> +  ] ++ lib.optionals (lib.versionOlder version "29") [

nit(non-blocking): instead of adding an optional list, the local pattern is to use `optionalString` in the list.
