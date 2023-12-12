From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonobuoy: update metadata, add update script and version test
Date: Tue, 12 Dec 2023 07:22:12 +0000
Message-ID: <273307.rc1423540462@nixpkgs.nixlore.dev>
In-Reply-To: <273307.rc1422276613@nixpkgs.nixlore.dev>
References: <273307@nixpkgs.nixlore.dev> <273307.rc1422276613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273307#discussion_r1423540462
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/sonobuoy/update.sh b/pkgs/applications/networking/cluster/sonobuoy/update.sh
> @@ -0,0 +1,38 @@
> [...]
> +
> +# Do the actual update.
> +nix-update "${UPDATE_NIX_ATTR_PATH}"
> +
> +# Get the src metadata.
> +owner=$(nix-instantiate --eval -E "with import ./. {}; ${UPDATE_NIX_ATTR_PATH}.src.owner" | tr -d '"')
> +repo=$(nix-instantiate --eval -E "with import ./. {}; ${UPDATE_NIX_ATTR_PATH}.src.repo" | tr -d '"')
> +tag=$(nix-instantiate --eval -E "with import ./. {}; ${UPDATE_NIX_ATTR_PATH}.src.rev" | tr -d '"')

Done, thanks for the review.
