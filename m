From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.moveline-nvim: fix darwin support
Date: Sun, 12 Jan 2025 22:11:50 +0000
Message-ID: <373298.rc1912548274@nixpkgs.nixlore.dev>
In-Reply-To: <373298.patch.2749f3be5ad0@nixpkgs.nixlore.dev>
References: <373298@nixpkgs.nixlore.dev> <373298.patch.2749f3be5ad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373298#discussion_r1912548274
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix
> @@ -32,18 +33,19 @@ vimUtils.buildVimPlugin {
>  
>    preInstall = ''

```suggestion
  preInstall =
  let
    extension = stdenv.hostPlatform.extensions.sharedLibrary;
  in 
  # https://github.com/neovim/neovim/issues/21749
  # Need to still copy it as `so` because neovim doesn't check for `dylib`
  ''
    mkdir -p lua
    ln -s ${moveline-lib}/lib/libmoveline${extension} lua/moveline.so
  '';
```
It's better to keep comments out of derivations to avoid rebuilds.
This is a suggestion.
