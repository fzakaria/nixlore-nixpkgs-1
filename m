From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] image/repart: build image with buildPackages
Date: Tue, 19 Dec 2023 05:40:05 +0000
Message-ID: <275283.rc1430936694@nixpkgs.nixlore.dev>
In-Reply-To: <275283.patch.f58c5e715444@nixpkgs.nixlore.dev>
References: <275283@nixpkgs.nixlore.dev> <275283.patch.f58c5e715444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275283#discussion_r1430936694
X-GitHub-Login: Mic92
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

Usually this should be enough to make splicing work...

```suggestion
      pkgs.callPackage
```
