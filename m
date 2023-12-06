From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.ddterm: fix gjs path
Date: Wed, 06 Dec 2023 22:16:58 +0000
Message-ID: <272555.rc1418038643@nixpkgs.nixlore.dev>
In-Reply-To: <272555.patch.ebbfa9185740@nixpkgs.nixlore.dev>
References: <272555@nixpkgs.nixlore.dev> <272555.patch.ebbfa9185740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272555#discussion_r1418038643
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -49,6 +49,7 @@ super: lib.trivial.pipe super [
>      nativeBuildInputs = [ gobject-introspection wrapGAppsHook ];
>      buildInputs = [ vte ];
>      postFixup = ''
> +      substituteInPlace "$out/share/gnome-shell/extensions/ddterm@amezin.github.com/bin/com.github.amezin.ddterm" --replace "gjs" "${gjs}/bin/gjs"

This could also be `--prefix PATH` or `--suffix PATH` on `wrapGApp` but the [`makeWrapper` docs](https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper) seem to suggest preferring `substituteInPlace`:

> \# Be advised that paths often should be patched in directly
> \# (via string replacements or in `configurePhase`).
