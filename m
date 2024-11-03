From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add a checkPhase in the wrapper
Date: Sun, 03 Nov 2024 16:27:33 +0000
Message-ID: <352727.rc1827017831@nixpkgs.nixlore.dev>
In-Reply-To: <352727.rc1826520315@nixpkgs.nixlore.dev>
References: <352727@nixpkgs.nixlore.dev> <352727.rc1826520315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352727#discussion_r1827017831
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -147,7 +148,7 @@ let
>  
>      pname = "neovim";
>      version = lib.getVersion neovim-unwrapped;
> -  in {
> +  in builtins.removeAttrs attrs ["extraPython3Packages" "extraLuaPackages" ] // {

that's how most builders work so I am not sure. It's a style tradeoff. Anyhow I've reverted it since it seems confusing and might have some unforeseen consequences
