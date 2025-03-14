From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Mar 2025 14:11:20 +0000
Message-ID: <380691.rc1995655815@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc1956338114@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc1956338114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1995655815
X-GitHub-Login: MattSturgeon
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

@khaneliman Does this block this PR? If so maybe an interim solution is needed and/or the follow up PR should be worked on before this is merged?

One option may be tweaking the old updater to spit out the new `generated.json` format (in a smaller PR). That way this impl and the old impl could be used interchangeably for a while.

Or is the issue that the new `generated.json` file itself doesn't know how to represent treesitter grammars? They could always be moved to their own json file if that's simpler.
