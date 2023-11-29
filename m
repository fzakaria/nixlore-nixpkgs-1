From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: hardcode gsettings schemas
Date: Wed, 29 Nov 2023 22:00:06 +0000
Message-ID: <271037.rc1409916548@nixpkgs.nixlore.dev>
In-Reply-To: <271037.patch.30c1ada151a9@nixpkgs.nixlore.dev>
References: <271037@nixpkgs.nixlore.dev> <271037.patch.30c1ada151a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271037#discussion_r1409916548
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -179,6 +181,12 @@ stdenv.mkDerivation (finalAttrs: {
>    # See: https://developer.gnome.org/gtk3/stable/gtk-building.html#extra-configuration-options
>    env.NIX_CFLAGS_COMPILE = "-DG_ENABLE_DEBUG -DG_DISABLE_CAST_CHECKS";
>  
> +  prePatch = ''
> +    substitute ${./patches/3.0-hardcode-gsettings.patch} hardcode-gsettings.patch \
> +      --subst-var-by gtk ${glib.makeSchemaPath "$out" "${finalAttrs.pname}-${finalAttrs.version}"}
> +    patches="$patches $PWD/hardcode-gsettings.patch"

Needs comment.
