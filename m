From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-terminal: init at 0.14.1-alpha
Date: Fri, 28 Feb 2025 20:12:12 +0000
Message-ID: <383162.rc1975960833@nixpkgs.nixlore.dev>
In-Reply-To: <383162.patch.b38b9c493f3c@nixpkgs.nixlore.dev>
References: <383162@nixpkgs.nixlore.dev> <383162.patch.b38b9c493f3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383162#discussion_r1975960833
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    ldflags+=" -X github.com/lightninglabs/pool.Commit=$(cat POOL_COMMIT)"
> +    ldflags+=" -X github.com/lightninglabs/taproot-assets.Commit=$(cat TAP_COMMIT)"
> +    # Note that this is build.Commit, not Commit,
> +    # this may be why Makefile uses COMMIT and not LND_COMMIT here,
> +    # so let's do the same.
> +    ldflags+=" -X github.com/lightningnetwork/lnd/build.Commit=${src.tag}"
> +    ldflags+=" -X github.com/lightningnetwork/lnd/build.CommitHash=$(cat COMMIT)"
> +  '';

as described above, let's drop this block and add flags to ldflags
