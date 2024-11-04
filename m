From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: update fallback paths automatically
Date: Mon, 04 Nov 2024 10:50:28 +0000
Message-ID: <353621.rc1827538827@nixpkgs.nixlore.dev>
In-Reply-To: <353621.patch.caa10b055f92@nixpkgs.nixlore.dev>
References: <353621@nixpkgs.nixlore.dev> <353621.patch.caa10b055f92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353621#discussion_r1827538827
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/update-all.sh b/pkgs/tools/package-management/nix/update-all.sh
> @@ -8,11 +8,20 @@ NIXPKGS_DIR=$(readlink -f "$SCRIPT_DIR/../../../..")
> [...]
> +
>  for name in $nix_versions; do
>      minor_version=${name#nix_*_}
>      if [[ "$name" = "nix_2_3" ]]; then # not maintained by the nix team
>          continue
>      fi
> +    if [[ "$name" = "nix_${stable_version_trimmed//./_}" ]]; then
> +        curl https://releases.nixos.org/nix/nix-$stable_version_full/fallback-paths.nix > nixos/modules/installer/tools/nix-fallback-paths.nix

Ah. We need a git add here.
