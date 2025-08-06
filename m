From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 06 Aug 2025 19:38:48 +0000
Message-ID: <380691.rc2258100254@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc2258084668@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc2258084668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2258100254
X-GitHub-Login: khaneliman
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

Yeah, I believe @PerchunPak had a previous PR for pulling out the non github plugins into `non-generated` in anticipation for this update. https://github.com/NixOS/nixpkgs/pull/376366 It was only a handful of plugins so we just moved them out, for now. But, for a long-term solution... we should be flexible with the sources, eventually.
