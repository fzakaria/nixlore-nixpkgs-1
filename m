From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.sonarlint-nvim: init at 0-unstable-2025-04-18
Date: Sun, 02 Feb 2025 09:43:50 +0000
Message-ID: <377720.rc1938448034@nixpkgs.nixlore.dev>
In-Reply-To: <377720@nixpkgs.nixlore.dev>
References: <377720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377720#discussion_r1938448034
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2890,6 +2890,10 @@ in
>  
>    sniprun = callPackage ./non-generated/sniprun { };
>  
> +  sonarlint-nvim = super.sonarlint-nvim.overrideAttrs {
> +    dependencies = [nodejs];

```suggestion
    runtimeDeps = [nodejs];
```

`dependencies` is only for plugins (also `runtimeDeps` is used only in neovim in unstable)
