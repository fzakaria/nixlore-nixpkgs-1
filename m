From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: 5.4 -> 5.5
Date: Sat, 30 Dec 2023 10:19:41 +0000
Message-ID: <275378.rc1438545613@nixpkgs.nixlore.dev>
In-Reply-To: <275378.patch.5e2080f83221@nixpkgs.nixlore.dev>
References: <275378@nixpkgs.nixlore.dev> <275378.patch.5e2080f83221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275378#discussion_r1438545613
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/update.sh b/pkgs/applications/office/gnucash/update.sh
> @@ -0,0 +1,24 @@
> [...]
> +src_hash=$(nix-hash --to-sri --type sha256 "$src_hash")
> +src_doc_hash=$(nix-prefetch-github Gnucash gnucash-docs --rev "$latest_version" | jq -r .sha256)
> +src_doc_hash=$(nix-hash --to-sri --type sha256 "$src_doc_hash")
> +
> +cd "$(dirname "${BASH_SOURCE[0]}")"
> +sed -i default.nix -e "s|$old_src_hash|$src_hash|"
> +sed -i default.nix -e "s|$old_src_doc_hash|$src_doc_hash|"
> +sed -i default.nix -e "s|\"${UPDATE_NIX_OLD_VERSION}\"|\"${latest_version}\"|"

Consider restricting this to the ` version =` line:

    sed -i default.nix -e "/ version = /s|\"${UPDATE_NIX_OLD_VERSION}\"|\"${latest_version}\"|"
