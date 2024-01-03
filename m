From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: 5.4 -> 5.5
Date: Wed, 03 Jan 2024 05:46:16 +0000
Message-ID: <275378.rc1440093896@nixpkgs.nixlore.dev>
In-Reply-To: <275378.rc1438543038@nixpkgs.nixlore.dev>
References: <275378@nixpkgs.nixlore.dev> <275378.rc1438543038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275378#discussion_r1440093896
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/update.sh b/pkgs/applications/office/gnucash/update.sh
> @@ -0,0 +1,24 @@
> [...]
> +fi
> +
> +old_src_hash=$(nix-instantiate --eval -A gnucash.src.outputHash | tr -d '"')
> +old_src_doc_hash=$(nix-instantiate --eval -A gnucash.docs.src.outputHash | tr -d '"')
> +
> +src_hash=$(nix-prefetch-url https://github.com/Gnucash/gnucash/releases/download/$latest_version/gnucash-$latest_version.tar.bz2)
> +src_hash=$(nix-hash --to-sri --type sha256 "$src_hash")
> +src_doc_hash=$(nix-prefetch-github Gnucash gnucash-docs --rev "$latest_version" | jq -r .sha256)

Well, 23.05 support [just ended 2023-12-31](https://nixos.org/manual/nixos/stable/release-notes#sec-release-23.05), so requiring that package maintainers running update scripts be on a supported release (or unstable/master) seems fine.
