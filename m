From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgbrd-grabber: 7.10.0 -> 7.12.2
Date: Mon, 20 May 2024 20:05:02 +0000
Message-ID: <312447.rc1607218233@nixpkgs.nixlore.dev>
In-Reply-To: <312447.patch.31c78cbfe6e2@nixpkgs.nixlore.dev>
References: <312447@nixpkgs.nixlore.dev> <312447.patch.31c78cbfe6e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312447#discussion_r1607218233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imgbrd-grabber/package.nix b/pkgs/by-name/im/imgbrd-grabber/package.nix
> @@ -35,43 +30,46 @@ stdenv.mkDerivation rec {
> [...]
>      # the package.sh script provides some install helpers
>      # using this might make it easier to maintain/less likely for the
>      # install phase to fail across version bumps
> -    patchShebangs ./scripts/package.sh
> +    patchShebangs ../scripts/package.sh
> +  '';
>  
> +  patchPhase = ''

Not only will not postPatch run now but also patches will be broken. This should all be moved to postPatch
