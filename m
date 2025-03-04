From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Tue, 04 Mar 2025 03:28:53 +0000
Message-ID: <351056.rc1978549201@nixpkgs.nixlore.dev>
In-Reply-To: <351056.patch.4c9a7a648104@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev> <351056.patch.4c9a7a648104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1978549201
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-package-sets b/pkgs/applications/editors/emacs/elisp-packages/update-package-sets
> @@ -0,0 +1,54 @@
> [...]
> +
> +update_set(){
> +    local PKGSET="$1"
> +
> +    local output="${PKGSET}-generated.nix"
> +    local script="${PKGSET}-packages.sh"
> +
> +    eval "${script} --names ${EMACS2NIX}/names.nix -o ${output}"

`eval` can be removed.
