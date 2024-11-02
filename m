From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add a checkPhase in the wrapper
Date: Sat, 02 Nov 2024 07:46:43 +0000
Message-ID: <352727.rc1826520315@nixpkgs.nixlore.dev>
In-Reply-To: <352727.patch.564a2846bbd0@nixpkgs.nixlore.dev>
References: <352727@nixpkgs.nixlore.dev> <352727.patch.564a2846bbd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352727#discussion_r1826520315
X-GitHub-Login: GaetanLepage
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

Is that related to enabling the check phase ?
