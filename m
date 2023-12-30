From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: 5.4 -> 5.5
Date: Sat, 30 Dec 2023 10:11:41 +0000
Message-ID: <275378.rc1438543038@nixpkgs.nixlore.dev>
In-Reply-To: <275378.patch.5e2080f83221@nixpkgs.nixlore.dev>
References: <275378@nixpkgs.nixlore.dev> <275378.patch.5e2080f83221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275378#discussion_r1438543038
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

When I run `nix-prefetch-github`, I don't get a `sha256` field.  I get a `hash` field instead.  I'm not sure why it's different.  This causes the update to fail:

		$ nix-shell maintainers/scripts/update.nix --argstr package gnucash
		...
		Running update for:
		 - gnucash-5.4: UPDATING ...
		 - gnucash-5.4: ERROR

		--- SHOWING ERROR LOG FOR gnucash-5.4 ----------------------
		...
		+ src_hash=sha256-tNr2e7iStwYyP2Lp+pckIDnX3QouHhB3HgwlgX3Q7Ts=
		++ nix-prefetch-github Gnucash gnucash-docs --rev 5.5
		++ jq -r .sha256
		+ src_doc_hash=null
		++ nix-hash --to-sri --type sha256 null
		error: hash 'null' has wrong length for hash type 'sha256'
		+ src_doc_hash=

You can make it work either way by using `jq -r '.hash // .sha256'`
