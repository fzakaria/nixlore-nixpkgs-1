From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] g-golf: init at 0.8.5
Date: Mon, 21 Jul 2025 22:16:25 +0000
Message-ID: <410234.rc2220470032@nixpkgs.nixlore.dev>
In-Reply-To: <410234.rc2217447648@nixpkgs.nixlore.dev>
References: <410234@nixpkgs.nixlore.dev> <410234.rc2217447648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410234#discussion_r2220470032
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/g-/g-golf/package.nix b/pkgs/by-name/g-/g-golf/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  buildInputs = [
> +    gobject-introspection
> +  ];
> +
> +  postPatch = ''
> +    sed -i 's|libgirepository-1.0|${gobject-introspection}/lib/libgirepository-1.0.so|' g-golf/init.scm
> +    sed -i "s|libglib-2.0|${glib.out}/lib/libglib-2.0.so|" g-golf/init.scm
> +    sed -i "s|libgobject-2.0|${glib.out}/lib/libgobject-2.0.so|" g-golf/init.scm

It looks like the way this is supposed to work is with [GUILE_EXTENSIONS_PATH](https://www.gnu.org/software/guile/manual/html_node/Environment-Variables.html#index-GUILE_005fEXTENSIONS_005fPATH).

But since this needs to be propagated (as you found by the broken examples), this would probably need to be added to the `guile` package itself, and then have this package use `propagatedBuildInputs` to make dependencies available downstream.

Not sure who maintains this interpreter though.
