From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimUtils: plugins shouldn't be overrided by dependencies
Date: Fri, 15 Nov 2024 12:59:55 +0000
Message-ID: <355680.rc1843724439@nixpkgs.nixlore.dev>
In-Reply-To: <355680.rc1843717766@nixpkgs.nixlore.dev>
References: <355680@nixpkgs.nixlore.dev> <355680.rc1843717766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355680#discussion_r1843724439
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
> @@ -149,13 +149,12 @@ let
> [...]
>      drv // { dependencies = map (pluginToDrv knownPlugins) (drv.dependencies or []); };
>  
> -  # transitive closure of plugin dependencies (plugin needs to be a derivation)
> -  transitiveClosure = plugin:
> -    [ plugin ] ++ (
> -      lib.unique (builtins.concatLists (map transitiveClosure plugin.dependencies or []))
> -    );
> +  reverseUniq = list: lib.reverseList (lib.unique (lib.reverseList list));

lib.unique keeps the first same element but I want to keep the last one.
