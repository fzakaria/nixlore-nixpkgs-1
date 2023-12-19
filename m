From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] image/repart: build image with buildPackages
Date: Tue, 19 Dec 2023 06:41:32 +0000
Message-ID: <275283.rc1430982909@nixpkgs.nixlore.dev>
In-Reply-To: <275283.rc1430936694@nixpkgs.nixlore.dev>
References: <275283@nixpkgs.nixlore.dev> <275283.rc1430936694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275283#discussion_r1430982909
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
> @@ -183,30 +156,12 @@ in
> [...]
> -          --seed="${cfg.seed}" \
> -          --definitions="$amendedRepartDefinitions" \
> -          --split="${lib.boolToString cfg.split}" \
> -          --json=pretty \
> -          image.raw \
> -          | tee repart-output.json
> -      '';
> +      pkgs.buildPackages.callPackage

See further comments on this PR.
