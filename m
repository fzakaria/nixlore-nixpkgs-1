From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: use more robust directory detection in Bash scripts
Date: Tue, 13 May 2025 17:35:53 +0000
Message-ID: <406230.rc2087337310@nixpkgs.nixlore.dev>
In-Reply-To: <406230.rc2087128840@nixpkgs.nixlore.dev>
References: <406230@nixpkgs.nixlore.dev> <406230.rc2087128840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406230#discussion_r2087337310
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update b/pkgs/applications/editors/emacs/elisp-packages/update
> @@ -1,8 +1,9 @@
>  #!/usr/bin/env bash
>  set -euo pipefail
>  
> -SCRIPT_DIR="$( cd "$(dirname "$0")" ; pwd -P )"
> -cd "$SCRIPT_DIR"
> +SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[@]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[@]}" || echo .)")"; pwd)

> Is all these necessary? For example, readlink probably is not needed here.

Check the [post](https://www.binaryphile.com/bash/2020/01/12/determining-the-location-of-your-script-in-bash.html) that @AndersonTorres linked to in #402168, the rationale for the whole thing is explained there in detail.
