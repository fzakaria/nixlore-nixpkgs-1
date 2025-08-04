From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Mon, 04 Aug 2025 05:45:28 +0000
Message-ID: <380691.rc2250461678@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc1956338114@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc1956338114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2250461678
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -1,181 +1,213 @@
> [...]
> -            log.debug("Running command: %s", " ".join(cmd))
> -            nvim_treesitter_dir = subprocess.check_output(
> -                cmd, text=True, timeout=90
> -            ).strip()
> -
> -            generated = treesitter.update_grammars(nvim_treesitter_dir)
> -            treesitter_generated_nix_path = os.path.join(
> -                NIXPKGS_NVIMTREESITTER_FOLDER, "generated.nix"

> Does this block this PR? If so maybe an interim solution is needed and/or the follow up PR should be worked on before this is merged?

The tree-sitter updater can be run independently, so it is not blocking. Actually, since recently, we no longer run the nvim-treesitter updater automatically with the Vim plugins updater, because they use different branches of nvim-treesitter

> Or is the issue that the new `generated.json` file itself doesn't know how to represent treesitter grammars? They could always be moved to their own json file if that's simpler.

The nvim-treesitter updater already stores grammars in a separate lockfile
