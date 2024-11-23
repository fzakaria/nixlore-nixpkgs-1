From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add 'autoconfigure' setting
Date: Sat, 23 Nov 2024 18:41:14 +0000
Message-ID: <356271.rc1855247398@nixpkgs.nixlore.dev>
In-Reply-To: <356271.patch.0e67d166f0a7@nixpkgs.nixlore.dev>
References: <356271@nixpkgs.nixlore.dev> <356271.patch.0e67d166f0a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356271#discussion_r1855247398
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -87,11 +91,19 @@ let
>      packpathDirs.myNeovimPackages = myVimPackage;
>      finalPackdir = neovimUtils.packDir packpathDirs;
>  
> +    luaPluginRC = let
> +      op = acc: normalizedPlugin:
> +           acc ++ lib.optional (finalAttrs.autoconfigure && normalizedPlugin.plugin.passthru ? initLua) normalizedPlugin.plugin.passthru.initLua;
> +      in
> +        lib.foldl' op [] pluginsNormalized;

question: `foldl'` will reverse the order (correct me if mistaken). Do we care about this?
