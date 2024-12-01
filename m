From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: test aliases
Date: Sun, 01 Dec 2024 17:02:50 +0000
Message-ID: <360242.rc1864955532@nixpkgs.nixlore.dev>
In-Reply-To: <360242.rc1863956692@nixpkgs.nixlore.dev>
References: <360242@nixpkgs.nixlore.dev> <360242.rc1863956692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360242#discussion_r1864955532
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -59,6 +59,24 @@ jobs:
> [...]
> +          path: nixpkgs
> +
> +      - name: Install Nix
> +        uses: cachix/install-nix-action@08dcb3a5e62fa31e2da3d490afc4176ef55ecd72 # v30
> +
> +      - name: Query nixpkgs with aliases enabled to check for basic syntax errors
> +        run: |
> +          time nix-env -I ./nixpkgs -f ./nixpkgs -qa '*' --meta --option restrict-eval true --option allow-import-from-derivation false >/dev/null

Is `--meta` needed here, or is this an oversight?
