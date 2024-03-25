From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.ddterm: fix gjs path and dependencies
Date: Mon, 25 Mar 2024 20:37:10 +0000
Message-ID: <298973.rc1538205754@nixpkgs.nixlore.dev>
In-Reply-To: <298973.patch.d89c0a9689b3@nixpkgs.nixlore.dev>
References: <298973@nixpkgs.nixlore.dev> <298973.patch.d89c0a9689b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298973#discussion_r1538205754
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -47,9 +48,11 @@ super: lib.trivial.pipe super [
>  
>    (patchExtension "ddterm@amezin.github.com" (old: {
>      nativeBuildInputs = [ gobject-introspection wrapGAppsHook ];
> -    buildInputs = [ vte ];
> +    buildInputs = [ vte libhandy ];
> +    postPatch = ''
> +      sed -i '1s|^.*$|#!${gjs}/bin/gjs|' bin/com.github.amezin.ddterm

Could you use `substituteInPlace` with `--replace-fail` so that changes can be easily detected?
