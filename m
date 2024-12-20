From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: remove unnecessary dependency
Date: Fri, 20 Dec 2024 08:10:40 +0000
Message-ID: <366722.rc1893608091@nixpkgs.nixlore.dev>
In-Reply-To: <366722.rc1893602997@nixpkgs.nixlore.dev>
References: <366722@nixpkgs.nixlore.dev> <366722.rc1893602997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366722#discussion_r1893608091
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3389,10 +3385,6 @@ in
>      dependencies = [ self.tlib_vim ];
>    };
>  
> -  vim-addon-manager = super.vim-addon-manager.overrideAttrs {
> -    buildInputs = lib.optional stdenv.hostPlatform.isDarwin Cocoa;

Removing those has been made possible by [the recent huge darwin refactor](https://discourse.nixos.org/t/the-darwin-sdks-have-been-updated/55295).
