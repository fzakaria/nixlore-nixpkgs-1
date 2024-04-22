From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.ddterm: fix gjs path and dependencies
Date: Mon, 22 Apr 2024 15:18:08 +0000
Message-ID: <298973.rc1574941583@nixpkgs.nixlore.dev>
In-Reply-To: <298973.patch.d89c0a9689b3@nixpkgs.nixlore.dev>
References: <298973@nixpkgs.nixlore.dev> <298973.patch.d89c0a9689b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298973#discussion_r1574941583
X-GitHub-Login: Artturin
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
> +      substituteInPlace "bin/com.github.amezin.ddterm" --replace-fail "/usr/bin/gjs" "${gjs}/bin/gjs"
> +    '';

`> substituteStream(): ERROR: pattern /usr/bin/gjs doesn't match anything in file 'bin/com.github.amezin.ddterm'` when this pr is rebased on master (ddterm has been updated)
