From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_gaphor:_3.0.0_=E2=86=92_3.1.0;_overhaul_derivat?= =?utf-8?q?ion_builder?=
Date: Sat, 21 Jun 2025 13:04:31 +0000
Message-ID: <418335.rc2160033287@nixpkgs.nixlore.dev>
In-Reply-To: <418335.rc2160032803@nixpkgs.nixlore.dev>
References: <418335@nixpkgs.nixlore.dev> <418335.rc2160032803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418335#discussion_r2160033287
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaphor/package.nix b/pkgs/by-name/ga/gaphor/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    install -Dm644 data/logos/org.gaphor.Gaphor.svg -t \
> +                   $out/share/icons/hicolor/scalable/apps/
> +    install -Dm644 data/logos/org.gaphor.Gaphor-symbolic.svg -t  \
> +                   $out/share/icons/hicolor/symbolic/apps/
> +
> +    $out/bin/gaphor install-schemas \
> +                    --schemas-dir $out/share/glib-2.0/schemas \
> +                    --glib-compile-schemas ${glib.dev}/bin/glib-compile-schemas

https://github.com/gaphor/gaphor/blob/94ff98d5fe95b6f3b69e9ae03d5ec944041d74ca/gaphor/ui/installschemas/__init__.py#L18
https://github.com/gaphor/gaphor/blob/94ff98d5fe95b6f3b69e9ae03d5ec944041d74ca/gaphor/ui/installschemas/__init__.py#L41

It looks simple, so we would better install these ourselves.
