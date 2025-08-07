From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Thu, 07 Aug 2025 11:23:45 +0000
Message-ID: <380691.rc2259981305@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc2258084668@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc2258084668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2259981305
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

> updating packaging documentation to cover adding/maintaining non-github packages

[Already done](https://github.com/NixOS/nixpkgs/pull/380691/commits/c32ed73b72e5e66d17dc468a438e30cf57505742#diff-43ee4511bcdf830291fe52fdac9458f38d12ff4f803d64b9777a74d34e47024aR172)

> adding an update-script wrapper that runs all vimPlugins update scripts, including this one

@r-ryantm handles those updates. Also, such a script would probably be avoided as there is a bunch of Rust plugins in `non-generated` that are costly to build.

> But this PR could pivot from "TODO no GitHub support for now" to "this script only handles GitHub, other sources should define per-package update scripts".

Could you send a link where I have that TODO comment? I could not find it
