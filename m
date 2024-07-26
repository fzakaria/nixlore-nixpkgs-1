From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages.rustaceanvim: 4.25.1 -> 5.0.0
Date: Fri, 26 Jul 2024 12:54:23 +0000
Message-ID: <330157.rc1693022197@nixpkgs.nixlore.dev>
In-Reply-To: <330157.patch.25d45b3298ba@nixpkgs.nixlore.dev>
References: <330157@nixpkgs.nixlore.dev> <330157.patch.25d45b3298ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330157#discussion_r1693022197
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -9833,18 +9833,6 @@ final: prev:
>      meta.homepage = "https://github.com/rust-lang/rust.vim/";
>    };
>  
> -  rustaceanvim = buildNeovimPlugin {

The hybrid way made sense while there was interrogations about how well we can support luarocks.org. It made it possible to bypass the nixpkgs lua infrastructure easily. 
Now that the nixpkgs infra is a lot better and we have NURR, I believe we have robust enough bases to have something that would automate the
```
rustaceanvim = neovimUtils.buildNeovimPlugin { luaAttr = "rustaceanvim"; };
```
part.
maybe sthg like `buildNeovimPlugin lua.pkgs.rustaceanvim` with lua coming from neovim. I dont have all the details in mind but something worth investigating. cc @GaetanLepage
