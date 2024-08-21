From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] xen: code quality updates and generic patch deduplication
Date: Wed, 21 Aug 2024 00:49:59 +0000
Message-ID: <333948.rc1724143007@nixpkgs.nixlore.dev>
In-Reply-To: <333948.patch.70ff32c47bea@nixpkgs.nixlore.dev>
References: <333948@nixpkgs.nixlore.dev> <333948.patch.70ff32c47bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333948#discussion_r1724143007
X-GitHub-Login: emilazy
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

I think this is an improvement and I don’t mean to discourage it, but I do want to link https://mywiki.wooledge.org/BashFAQ/105 just to keep you on your toes in future about the *many* surprising pitfalls `errexit` and `pipefail` have.
