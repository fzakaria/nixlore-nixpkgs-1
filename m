From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: make the derivation more composable
Date: Thu, 10 Oct 2024 22:30:35 +0000
Message-ID: <344541.rc1796167349@nixpkgs.nixlore.dev>
In-Reply-To: <344541.patch.2b42c16efb3f@nixpkgs.nixlore.dev>
References: <344541@nixpkgs.nixlore.dev> <344541.patch.2b42c16efb3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344541#discussion_r1796167349
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -13,46 +13,11 @@
> [...]
> -   The caller is responsible for writing the init.vim and adding it to the wrapped
> -   arguments (["-u" writeText "init.vim" GENERATEDRC)]).
> -   This makes it possible to write the config anywhere: on a per-project basis
> -   .nvimrc or in $XDG_CONFIG_HOME/nvim/init.vim to avoid sideeffects.
> -   Indeed, note that wrapping with `-u init.vim` has sideeffects like .nvimrc wont be loaded
> -   anymore, $MYVIMRC wont be set etc
> -   */
> -  makeNeovimConfig =

Is this removed? Could you add a deprecation stub that throws an appropriate error message for any publicly exposed functions/etc that have been removed?
