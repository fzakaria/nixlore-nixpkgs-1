From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: make the derivation more composable
Date: Sat, 05 Oct 2024 03:49:04 +0000
Message-ID: <344541.rc1788502911@nixpkgs.nixlore.dev>
In-Reply-To: <344541.rc1788502235@nixpkgs.nixlore.dev>
References: <344541@nixpkgs.nixlore.dev> <344541.rc1788502235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344541#discussion_r1788502911
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -13,46 +13,11 @@
> [...]
> -  makeNeovimConfig =
> -    { withPython3 ? true
> -    /* the function you would have passed to python3.withPackages */
> -    , extraPython3Packages ? (_: [ ])
> -    , withNodeJs ? false
> -    , withRuby ? true
> -    /* the function you would have passed to lua.withPackages */
> -    , extraLuaPackages ? (_: [ ])

In relation to https://buildbot.nix-community.org/#/builders/2809/builds/1218 trying to figure out what we need to change in https://github.com/nix-community/nixvim/blob/0ca98d02104f7f0a703787a7a080a570b7f1bedd/modules/top-level/output.nix#L266
