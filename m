From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.ddterm: fix gjs path and dependencies
Date: Fri, 03 May 2024 11:40:19 +0000
Message-ID: <298973.rc1589092002@nixpkgs.nixlore.dev>
In-Reply-To: <298973.patch.d89c0a9689b3@nixpkgs.nixlore.dev>
References: <298973@nixpkgs.nixlore.dev> <298973.patch.d89c0a9689b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298973#discussion_r1589092002
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -46,10 +47,10 @@ super: lib.trivial.pipe super [
>    }))
>  
>    (patchExtension "ddterm@amezin.github.com" (old: {
> -    nativeBuildInputs = [ gobject-introspection wrapGAppsHook ];
> -    buildInputs = [ vte ];
> +    nativeBuildInputs = [ gjs gobject-introspection wrapGAppsHook ];
> +    buildInputs = [ vte libhandy ];

```suggestion
    nativeBuildInputs = [ gobject-introspection wrapGAppsHook ];
    buildInputs = [ gjs vte libhandy ];
```

Imagine you're cross-compiling from x86_64-linux to aarch64-linux, you'll certainly want `gjs` to be native to aarch64-linux so that it runs on the host. So `gjs` should be in `buildInputs`.
