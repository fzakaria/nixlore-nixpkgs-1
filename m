From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] xen: code quality updates and generic patch deduplication
Date: Wed, 21 Aug 2024 10:02:16 +0000
Message-ID: <333948.rc1724788341@nixpkgs.nixlore.dev>
In-Reply-To: <333948.rc1724143007@nixpkgs.nixlore.dev>
References: <333948@nixpkgs.nixlore.dev> <333948.rc1724143007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333948#discussion_r1724788341
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/update.sh b/pkgs/applications/virtualization/xen/update.sh
> @@ -1,8 +1,9 @@
>  #!/usr/bin/env nix-shell
>  #!nix-shell -i bash -p gitMinimal curl gnupg nix-prefetch-git nixfmt-rfc-style
>  # shellcheck disable=SC2206,SC2207 shell=bash
> -set -e
> -
> +set -o errexit
> +set -o pipefail
> +set -o nounset

Oh yes, but this is a relatively simple script that `errexit` should handle just fine.

Hopefully.

Maybe.
