From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: fix building with useSystemd = false
Date: Thu, 27 Mar 2025 08:41:45 +0000
Message-ID: <393045.rc2015964173@nixpkgs.nixlore.dev>
In-Reply-To: <393045.rc2013046668@nixpkgs.nixlore.dev>
References: <393045@nixpkgs.nixlore.dev> <393045.rc2013046668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393045#discussion_r2015964173
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polkit/package.nix b/pkgs/by-name/po/polkit/package.nix
> @@ -172,9 +175,13 @@ stdenv.mkDerivation rec {
>          mv "$DESTDIR/''${!o}" "''${!o}"
>      done
>      mv "$DESTDIR/etc" "$out"
> +    mv "$DESTDIR/usr/lib"/* "$out/lib"

How's that?

> Or maybe we could convince upstream to add options for the `.d` as well.

It was [hard enough](
https://github.com/polkit-org/polkit/pull/417#pullrequestreview-2057772070) to stop there being a hard dependency on systemd.pc.  Given that we need to have this moving mechanism for other stuff anyway, I don't think it's worth it.
