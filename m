From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: 5.4 -> 5.5
Date: Mon, 01 Jan 2024 09:19:30 +0000
Message-ID: <275378.rc1438991063@nixpkgs.nixlore.dev>
In-Reply-To: <275378.rc1438543038@nixpkgs.nixlore.dev>
References: <275378@nixpkgs.nixlore.dev> <275378.rc1438543038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275378#discussion_r1438991063
X-GitHub-Login: nevivurn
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

Oh, nix-prefetch-github [changed](https://github.com/seppeljordan/nix-prefetch-github#v700) its output format in 7.0.0, I'm seeing the same issue after updating channels.

I set `-I nixpkgs=./.` and left just `.hash` for now, please tell me if you think leaving both would be better.
