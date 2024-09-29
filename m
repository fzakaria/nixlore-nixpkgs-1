From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: make the derivation more composable
Date: Sun, 29 Sep 2024 21:41:54 +0000
Message-ID: <344541.rc1780185602@nixpkgs.nixlore.dev>
In-Reply-To: <344541.patch.2b42c16efb3f@nixpkgs.nixlore.dev>
References: <344541@nixpkgs.nixlore.dev> <344541.patch.2b42c16efb3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344541#discussion_r1780185602
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -13,113 +13,45 @@
> [...]
>          defaultPlugin = {
>            plugin = null;
>            config = null;
>            optional = false;
>          };
>        in
> +        # TODO use (coercedTo package (v: { plugin = v; }) pluginWithConfigType);
>          map (x: defaultPlugin // (if (x ? plugin) then x else { plugin = x; })) plugins;

Q: is there a module option somewhere that relates to this? I'm struggling to see how `types.coercedTo` is relevant otherwise
