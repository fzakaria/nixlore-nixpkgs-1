From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Feb 2025 15:43:43 +0000
Message-ID: <380691.rc1956349222@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc1956338114@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc1956338114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1956349222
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

Yes, too hard to implement currently. I will make a separate PR which makes treesitter updates separate from the general updater
