From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prepend `vimplugin` to neovim plugins name based on lua
Date: Sat, 13 Apr 2024 22:27:08 +0000
Message-ID: <303200.rc1564289426@nixpkgs.nixlore.dev>
In-Reply-To: <303200.rc1560539423@nixpkgs.nixlore.dev>
References: <303200@nixpkgs.nixlore.dev> <303200.rc1560539423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303200#discussion_r1564289426
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
> @@ -27,8 +26,7 @@ rec {
>      }@attrs:
>      let
>        drv = stdenv.mkDerivation (attrs // {
> -        name = namePrefix + name;

you are the voice of reason, I should not break stuff this close to a release. I will need to remove some of these deprecation notices after the release since the vim ecosystem has several.
Is it better like this ?
