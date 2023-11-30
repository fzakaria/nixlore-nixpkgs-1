From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Thu, 30 Nov 2023 03:34:47 +0000
Message-ID: <269356.rc1410116209@nixpkgs.nixlore.dev>
In-Reply-To: <269356.rc1406967782@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.rc1406967782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1410116209
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/release.nix b/lib/tests/release.nix
> @@ -60,6 +60,15 @@ let
> [...]
> +      cp -r ${../../pkgs} pkgs
> +      cp -r ${../../default.nix} default.nix
> +      cp -r ${../../nixos} nixos
> +      cp -r ${../../maintainers} maintainers
> +      cp -r ${../../.version} .version
> +      cp -r ${../../doc} doc
> +      echo "Running pkgs/top-level/release-attrpaths-superset.nix"
> +      nix-instantiate --eval --strict --json pkgs/top-level/release-attrpaths-superset.nix -A names > /dev/null

The problem is that ofborg is out of tree and tends to ignore pull requests.

I don't think this PR should block on the ofborg maintainers getting around to reviewing and merging the PR.  But I would definitely be okay with reverting this change whenever they *do* get around to that.

This is a big PR; it's going to turn into merge-conflict hell if I have to wait for them.
