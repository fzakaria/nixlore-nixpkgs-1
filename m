From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] elisp bulk update
Date: Mon, 25 Mar 2024 19:45:39 +0000
Message-ID: <298699.rc1538146334@nixpkgs.nixlore.dev>
In-Reply-To: <298699.r1958641602@nixpkgs.nixlore.dev>
References: <298699@nixpkgs.nixlore.dev> <298699.r1958641602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298699#discussion_r1538146334
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay
> @@ -1,26 +1,27 @@
> -#!/usr/bin/env nix-shell
> -#! nix-shell -i bash -p curl nix coreutils
> +#!/usr/bin/env nix
> +#! nix shell nixpkgs#bash nixpkgs#curl nixpkgs#nix nixpkgs#coreutils --command bash

I do not think this is a good idea because it needs experimental features `nix-command` and `flakes` which users may not or do not want to set.
