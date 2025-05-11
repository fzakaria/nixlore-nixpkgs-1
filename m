From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: use more robust directory detection in Bash scripts
Date: Sun, 11 May 2025 21:19:03 +0000
Message-ID: <406230.rc2083623678@nixpkgs.nixlore.dev>
In-Reply-To: <406230.patch.1bd74837878f@nixpkgs.nixlore.dev>
References: <406230@nixpkgs.nixlore.dev> <406230.patch.1bd74837878f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406230#discussion_r2083623678
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-melpa b/pkgs/applications/editors/emacs/elisp-packages/update-melpa
> @@ -1,6 +1,6 @@
>  #! /usr/bin/env nix-shell
>  #! nix-shell --show-trace ./updater-emacs.nix -i bash
>  
> -SCRIPT_DIR="$( cd "$(dirname "$0")" ; pwd -P )"
> +SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[@]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[@]}" || echo .)")"; pwd)
>  
> -exec emacs --fg-daemon=updater --quick -l $SCRIPT_DIR/update-melpa.el -f run-updater "$@"
> +exec emacs --fg-daemon=updater --quick -l $SCRIPT_DIRECTORY/update-melpa.el -f run-updater "$@"

Out of an abundance of caution, I’d suggest wrapping `$SCRIPT_DIRECTORY` in double quotes (as in previous instances of this commit), to protect against spaces in paths, which would break the command.
Either `"$SCRIPT_DIRECTORY"/update-melpa.el` or `"$SCRIPT_DIRECTORY/update-melpa.el"`, depending on your taste. (I’m partial to the first form, but not sure what the custom is in nixpkgs, if any).
