From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mamba-ssm: init at 2.2.2
Date: Sat, 21 Sep 2024 03:11:11 +0000
Message-ID: <341195.rc1769460929@nixpkgs.nixlore.dev>
In-Reply-To: <341195.rc1759624818@nixpkgs.nixlore.dev>
References: <341195@nixpkgs.nixlore.dev> <341195.rc1759624818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341195#discussion_r1769460929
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

I agree that `build-system` is incomplete since it does not support cross compiling.
However, python modules will separate build and runtime dependencies, and `dependencies` will no longer be available during build.
So, in this case, we need to add torch not only to `dependencies` but also to `build-system`.
