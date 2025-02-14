From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Feb 2025 15:41:00 +0000
Message-ID: <380691.rc1956345387@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1956345387
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -1,181 +1,213 @@
> [...]
> +@define
> +class VimImpl(ABCBase[VimEntry, VimEntryInfo]):
> +    """Implementation for managing Vim plugin entries.
> +
> +    Handles reading/writing plugin information from CSV files and updating plugin data.
> +    """
> +
> +    _default_input_file: Path = field(init=False, default=ROOT / "generated-input.csv")

This file isn't actually generated, we manually manage it. or has that changed?
