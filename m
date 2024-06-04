From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: add `extraExtensions` argument
Date: Tue, 04 Jun 2024 23:50:02 +0000
Message-ID: <313420.rc1626755694@nixpkgs.nixlore.dev>
In-Reply-To: <313420.rc1623455757@nixpkgs.nixlore.dev>
References: <313420@nixpkgs.nixlore.dev> <313420.rc1623455757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313420#discussion_r1626755694
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
> @@ -134,19 +136,19 @@ stdenv.mkDerivation rec {
> [...]
>    postFixup =
>      ''
> -      # Fix program name in --help
> -      substituteInPlace $out/bin/pass \
> -        --replace 'PROGRAM="''${0##*/}"' "PROGRAM=pass"
> +        # Fix program name in --help
> +        substituteInPlace $out/bin/pass \
> +          --replace 'PROGRAM="''${0##*/}"' "PROGRAM=pass"

This is the result of running `nixfmt-rfc-style` on `pkgs/tools/security/pass/default.nix`. Running `nixfmt-rfc-style --check ./pkgs/tools/security/pass/default.nix` outputs nothing while returning successfully.

Are you certain that the indentation should be removed?
