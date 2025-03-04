From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Tue, 04 Mar 2025 03:33:27 +0000
Message-ID: <351056.rc1978551719@nixpkgs.nixlore.dev>
In-Reply-To: <351056.patch.c6545be43669@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev> <351056.patch.c6545be43669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1978551719
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update b/pkgs/applications/editors/emacs/elisp-packages/update
> @@ -1,10 +1,12 @@
> [...]
> +SCRIPT_DIR=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
> +cd "${SCRIPT_DIR}"
>  
>  ./update-from-overlay
>  
>  ./update-manual
> -git commit -m "emacs.pkgs.manualPackages: $(date --iso)" -- .
> +git commit -m "emacsPackages.manualPackages: updated at $(date --iso) (non-interactively)" -- .

> non-interactively

Is there a "interactive" version?
