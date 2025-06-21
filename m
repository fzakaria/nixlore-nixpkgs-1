From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_gaphor:_3.0.0_=E2=86=92_3.1.0;_overhaul_derivat?= =?utf-8?q?ion_builder?=
Date: Sat, 21 Jun 2025 13:02:17 +0000
Message-ID: <418335.rc2160032803@nixpkgs.nixlore.dev>
In-Reply-To: <418335.patch.ee4b8baf8b58@nixpkgs.nixlore.dev>
References: <418335@nixpkgs.nixlore.dev> <418335.patch.ee4b8baf8b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418335#discussion_r2160032803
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

This breaks cross compilation, but I guess we cannot avoid it.

And even if it is installed, it still complaints about not finding schema:

```
=> ./results/gaphor-x86_64-linux/bin/gaphor 
gaphor.settings WARNING Settings schema not found and settings won’t be saved. Run `gaphor install-schemas`.
```
