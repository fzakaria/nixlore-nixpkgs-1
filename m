From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.locale: restore locale data
Date: Fri, 11 Oct 2024 20:35:55 +0000
Message-ID: <347817.rc1797401839@nixpkgs.nixlore.dev>
In-Reply-To: <347817.rc1796563805@nixpkgs.nixlore.dev>
References: <347817@nixpkgs.nixlore.dev> <347817.rc1796563805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347817#discussion_r1797401839
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/package.nix
> @@ -63,6 +77,28 @@ mkAppleDerivation {
> [...]
> +        --replace-fail /usr/share/locale /share/locale \
> +        --replace-fail '-o ''${BINOWN} -g ''${BINGRP}' "" \
> +        --replace-warn "rsync -a" "cp -r"
> +    done
> +
> +    # Update `bsdmake` references to `bmake`
> +    substituteInPlace "$LOCALE_TOPLEVEL/Makefile" \
> +      --replace-fail bsdmake bmake

We don’t because I deleted it and replaced it with bmake, which is the portable BSD make from NetBSD.
