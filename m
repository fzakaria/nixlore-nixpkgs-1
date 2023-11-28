From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Tue, 28 Nov 2023 01:28:24 +0000
Message-ID: <269356.rc1406967782@nixpkgs.nixlore.dev>
In-Reply-To: <269356.patch.8f34a10d6a74@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.patch.8f34a10d6a74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1406967782
X-GitHub-Login: infinisil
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

This should definitely not be here, instead it should be done after merging with an ofborg PR, see https://github.com/NixOS/ofborg/blob/de415d372959b7e6fc6b2f6c95f0c21e5010348d/ofborg/src/tasks/eval/nixpkgs.rs#L440
