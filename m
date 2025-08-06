From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 06 Aug 2025 20:20:02 +0000
Message-ID: <380691.rc2258203530@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc2258084668@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc2258084668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2258203530
X-GitHub-Login: PerchunPak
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

I agree that losing support for non-GitHub plugins is controversial, but it is a trade-off that is worth making. I added this information to "features we lose" in the PR description, but also duplicated it here

> There is only 26 non-GitHub Vim plugins in nixpkgs, and adding support for every possible Git hosting platform is too big a maintenance burden. Remember that this rewrite also fetches all metadata for the plugin. It is much easier and better to package those plugins in `non-generated` and update it using `nix-update`. It's either we lose metadata info for non-GitHub plugins or just package them manually
