From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: take into account plugin dependencies
Date: Fri, 14 Jun 2024 12:42:28 +0000
Message-ID: <319325.rc1639764126@nixpkgs.nixlore.dev>
In-Reply-To: <319325.rc1639201994@nixpkgs.nixlore.dev>
References: <319325@nixpkgs.nixlore.dev> <319325.rc1639201994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319325#discussion_r1639764126
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -13,6 +13,9 @@
>  neovim-unwrapped:
>  
>  let
> +  # inherit interpreter from neovim
> +  lua = neovim-unwrapped.lua;

it does need to match the neovim interpreter. the default LUA_PATH differs between lua versions. And when loading shared libraries, ABI differs as well
