From: "bptato" <bptato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chawan: init at 0-unstable-2024-03-01
Date: Wed, 06 Mar 2024 15:18:49 +0000
Message-ID: <292494.rc1514670694@nixpkgs.nixlore.dev>
In-Reply-To: <292494.rc1511994061@nixpkgs.nixlore.dev>
References: <292494@nixpkgs.nixlore.dev> <292494.rc1511994061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292494#discussion_r1514670694
X-GitHub-Login: bptato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chawan/package.nix b/pkgs/by-name/ch/chawan/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  postInstall =
> +  let
> +    makeWrapperArgs = ''
> +      --set MANCHA_CHA $out/bin/cha \
> +      --set MANCHA_MAN ${man}/bin/man \
> +      --prefix MANPATH : $out/share/man:$(${man}/bin/man -w)

Hi :)

I don't know what weird heuristics you ran into, but in any case, overriding MANPATH will probably not help.

mancha only ever touches MANPATH if -M is passed. In that case, it overrides it completely (like man(1) would). So it does not really make sense to set it specifically for the `man:` handler.

(In fact, mancha is just a wrapper around a modified version of w3mman2html.cgi, and it [looks like](https://github.com/NixOS/nixpkgs/blob/29d830243aeeded398237f0743f4d7265967df3c/pkgs/applications/networking/browsers/w3m/default.nix) w3m does not receive any MANPATH override in NixOS either.)
