From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Sun, 02 Jun 2024 17:50:32 +0000
Message-ID: <298944.rc1623618179@nixpkgs.nixlore.dev>
In-Reply-To: <298944.patch.67b5c21b5853@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev> <298944.patch.67b5c21b5853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#discussion_r1623618179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/webkit.nix b/pkgs/development/web/playwright/webkit.nix
> @@ -72,63 +69,55 @@ stdenv.mkDerivation {
> [...]
>    buildPhase = ''
>      cp -R . $out
> +
> +    # remove unused gtk browser
> +    rm -rf $out/minibrowser-gtk
> +
> +    wrapProgram $out/minibrowser-wpe/bin/MiniBrowser \
> +      --prefix GIO_EXTRA_MODULES ":" "${glib-networking}/lib/gio/modules/:$GIO_EXTRA_MODULES}" \

We prefix, so we don't need GIO_EXTRA_MODULES here
