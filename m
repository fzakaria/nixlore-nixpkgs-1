From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: use more robust directory detection in Bash scripts
Date: Tue, 13 May 2025 17:58:45 +0000
Message-ID: <406230.rc2087368989@nixpkgs.nixlore.dev>
In-Reply-To: <406230.rc2087128840@nixpkgs.nixlore.dev>
References: <406230@nixpkgs.nixlore.dev> <406230.rc2087128840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406230#discussion_r2087368989
X-GitHub-Login: jian-lin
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

I did not read that post, but I guess the gist is that `SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[@]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[@]}" || echo .)")"; pwd)` handles **every** case.  My concern is there are some unnecessary complexity for **this case**.
