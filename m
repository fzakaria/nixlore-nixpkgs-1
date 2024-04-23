From: "tmyllymaki" <tmyllymaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.ddterm: fix gjs path and dependencies
Date: Tue, 23 Apr 2024 14:36:12 +0000
Message-ID: <298973.rc1576376641@nixpkgs.nixlore.dev>
In-Reply-To: <298973.rc1574941583@nixpkgs.nixlore.dev>
References: <298973@nixpkgs.nixlore.dev> <298973.rc1574941583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298973#discussion_r1576376641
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
> +      substituteInPlace "bin/com.github.amezin.ddterm" --replace-fail "/usr/bin/gjs" "${gjs}/bin/gjs"
> +    '';

Rebased and applied the same fix as #304333
