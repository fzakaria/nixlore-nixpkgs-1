From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages, vimPlugins: update on 2024-10-28
Date: Mon, 28 Oct 2024 18:05:30 +0000
Message-ID: <351944.rc1819519443@nixpkgs.nixlore.dev>
In-Reply-To: <351944.patch.d396643b2950@nixpkgs.nixlore.dev>
References: <351944@nixpkgs.nixlore.dev> <351944.patch.d396643b2950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351944#discussion_r1819519443
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2558,11 +2558,7 @@ in
>    };
>  
>    vim-tabby = super.vim-tabby.overrideAttrs {
> -    postPatch = ''
> -      substituteInPlace autoload/tabby/globals.vim --replace-fail \
> -        "let g:tabby_node_binary = get(g:, 'tabby_node_binary', 'node')" \
> -        "let g:tabby_node_binary = get(g:, 'tabby_node_binary', '${nodejs}/bin/node')"

Node functionality moved to `tabby-agent`. You can customize the init command through a custom function https://github.com/TabbyML/vim-tabby?tab=readme-ov-file#installation
