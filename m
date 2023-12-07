From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.ddterm: fix gjs path
Date: Thu, 07 Dec 2023 00:00:31 +0000
Message-ID: <272555.rc1418140930@nixpkgs.nixlore.dev>
In-Reply-To: <272555.rc1418038643@nixpkgs.nixlore.dev>
References: <272555@nixpkgs.nixlore.dev> <272555.rc1418038643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272555#discussion_r1418140930
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -49,6 +49,7 @@ super: lib.trivial.pipe super [
>      nativeBuildInputs = [ gobject-introspection wrapGAppsHook ];
>      buildInputs = [ vte ];
>      postFixup = ''
> +      substituteInPlace "$out/share/gnome-shell/extensions/ddterm@amezin.github.com/bin/com.github.amezin.ddterm" --replace "gjs" "${gjs}/bin/gjs"

Oh I didn't know that, thanks
