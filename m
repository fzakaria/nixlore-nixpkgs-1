From: "tmyllymaki" <tmyllymaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.ddterm: fix gjs path and dependencies
Date: Tue, 26 Mar 2024 06:01:38 +0000
Message-ID: <298973.rc1538634665@nixpkgs.nixlore.dev>
In-Reply-To: <298973.rc1538205754@nixpkgs.nixlore.dev>
References: <298973@nixpkgs.nixlore.dev> <298973.rc1538205754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298973#discussion_r1538634665
X-GitHub-Login: tmyllymaki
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

I tried to modify the original `substituteInPlace` but couldn't figure out how to replace the whole line and not just the occurrence of the string. I think we need to replace the whole line as the shebang is specific to current system and might not be for example `#!/usr/bin/gjs`.

Is there a way to replace the whole line on match?
