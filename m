From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Fri, 01 Dec 2023 02:54:31 +0000
Message-ID: <269356.rc1411543083@nixpkgs.nixlore.dev>
In-Reply-To: <269356.rc1406967782@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.rc1406967782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1411543083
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

If we do this, let's at least have this in a separate section (variable/file/derivation) and a big comment above it, saying that this is only here temporarily until it's implemented in either GH Actions or Ofborg.
