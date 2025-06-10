From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/nixpkgs-vet: add badFiles and conflictingPaths checks
Date: Tue, 10 Jun 2025 13:29:05 +0000
Message-ID: <415551.rc2137912443@nixpkgs.nixlore.dev>
In-Reply-To: <415551.rc2137892819@nixpkgs.nixlore.dev>
References: <415551@nixpkgs.nixlore.dev> <415551.rc2137892819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415551#discussion_r2137912443
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/nixpkgs-vet.nix b/ci/nixpkgs-vet.nix
> @@ -29,5 +29,25 @@ runCommand "nixpkgs-vet"
> 
>      nixpkgs-vet --base ${filtered base} ${filtered head}
> 
> +    # TODO: Upstream into nixpkgs-vet, see:
> +    # https://github.com/NixOS/nixpkgs-vet/issues/164
> +    badFiles=$(find ${filtered head}/pkgs -type f -name '*.nix' -print | xargs grep -l '^[^#]*<nixpkgs/' || true)

I don't think this would help, at least not isolated here. Those checks have been a part of `nixpkgs-basic-release-checks.nix`, which, IIUC, is built by hydra?

So comments along those lines have always been forbidden already, as they were channel blockers.
