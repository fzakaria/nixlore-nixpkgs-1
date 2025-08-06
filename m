From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 06 Aug 2025 21:20:58 +0000
Message-ID: <380691.rc2258332684@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc2258084668@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc2258084668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2258332684
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/update.py b/pkgs/applications/editors/vim/plugins/utils/update.py
> @@ -1,170 +1,253 @@
> [...]
> -#
> -# (or the equivalent file /doc/languages-frameworks/vim.section.md
> -# from Nixpkgs master tree).
> +# docs: https://nixos.org/manual/nixpkgs/unstable/#adding-new-plugins-to-nixpkgs
>  #
> +# Note that this updater does not support anything but GitHub, because we want
> +# to support metadata fetching and it is problematic to do automatically for all
> +# platforms. If you want to package a non-GitHub plugin - place it to non-generated folder

This seems reasonable. However if that's the direction we want to go in, I'd like to see an effort towards:

- renaming `generated.json` to indicate it only relates to GitHub packages
- updating packaging documentation to cover adding/maintaining non-github packages
- adding an update-script wrapper that runs all vimPlugins update scripts, including this one

None of these feel like things that need to be done in this PR, especially not the wrapper script.

But this PR _could_ pivot from "TODO no GitHub support for now" to "this script only handles GitHub, other sources should define per-package update scripts".
