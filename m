From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: 5.4 -> 5.5
Date: Sat, 30 Dec 2023 09:47:31 +0000
Message-ID: <275378.rc1438534893@nixpkgs.nixlore.dev>
In-Reply-To: <275378.patch.5e2080f83221@nixpkgs.nixlore.dev>
References: <275378@nixpkgs.nixlore.dev> <275378.patch.5e2080f83221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275378#discussion_r1438534893
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/update.sh b/pkgs/applications/office/gnucash/update.sh
> @@ -0,0 +1,24 @@
> [...]
> +    echo "already up to date"
> +    exit 0
> +fi
> +
> +old_src_hash=$(nix-instantiate --eval -A gnucash.src.outputHash | tr -d '"')
> +old_src_doc_hash=$(nix-instantiate --eval -A gnucash.docs.src.outputHash | tr -d '"')
> +
> +src_hash=$(nix-prefetch-url https://github.com/Gnucash/gnucash/releases/download/$latest_version/gnucash-$latest_version.tar.bz2)

Add quotes:

    src_hash=$(nix-prefetch-url "https://github.com/Gnucash/gnucash/releases/download/$latest_version/gnucash-$latest_version.tar.bz2")
