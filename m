From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mamba-ssm: init at 2.2.2
Date: Sat, 14 Sep 2024 00:23:40 +0000
Message-ID: <341195.rc1759624818@nixpkgs.nixlore.dev>
In-Reply-To: <341195.patch.4337d63f1fae@nixpkgs.nixlore.dev>
References: <341195@nixpkgs.nixlore.dev> <341195.patch.4337d63f1fae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341195#discussion_r1759624818
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/causal-conv1d/default.nix b/pkgs/development/python-modules/causal-conv1d/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    owner = "Dao-AILab";
> +    repo = "causal-conv1d";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-p5x5u3zEmEMN3mWd88o3jmcpKUnovTvn7I9jIOj/ie0=";
> +  };
> +
> +  build-system = [
> +    ninja

Could you explicitly add `setuptools`, as this package depends on implicitly propagated setuptools from somewhere?
I'm sorry to say this is also in the future, but please add `torch` as well since it will not be able to access the runtime dependencies at build time.

These changes will reduce build failures caused by other packages.

If you are interested, the following issue may be helpful. https://github.com/NixOS/nixpkgs/issues/272178
