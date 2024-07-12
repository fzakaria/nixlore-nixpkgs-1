From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r2r,pythonPackages311.{flupy,vecs}: init at 0.2.51
Date: Fri, 12 Jul 2024 15:20:07 +0000
Message-ID: <326237.rc1676094253@nixpkgs.nixlore.dev>
In-Reply-To: <326237.patch.d329c17e7e4b@nixpkgs.nixlore.dev>
References: <326237@nixpkgs.nixlore.dev> <326237.patch.d329c17e7e4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326237#discussion_r1676094253
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vecs/default.nix b/pkgs/development/python-modules/vecs/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      src = fetchFromGitHub {
> +        owner = "pgvector";
> +        repo = "pgvector-python";
> +        rev = "refs/tags/v0.1.8";
> +        sha256 = "sha256-+0daPPZGVkqfZw0gOZwIl+knL/zZki9fs5kA3dYqPpE=";
> +      };
> +      nativeCheckInputs = [ ];
> +    }))

Can we use `pythonRelaxDeps`?

Even if you need `pgvector<0.2.0`, you cannot propagate the overridden package.
This is because it may cause PYTHOHNPATH conflicts.
In this case, you may want to set `meta.broken = versionAtLeast pgvector.version "0.2.0"` and override `vecs` with `r2r`.
