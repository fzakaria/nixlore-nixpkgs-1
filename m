From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: Sorts RECORD file in wheel archives to make them deterministic
Date: Thu, 17 Apr 2025 19:45:44 +0000
Message-ID: <397290.rc2049546410@nixpkgs.nixlore.dev>
In-Reply-To: <397290.rc2049542347@nixpkgs.nixlore.dev>
References: <397290@nixpkgs.nixlore.dev> <397290.rc2049542347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397290#discussion_r2049546410
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
> @@ -25,6 +25,12 @@ rustPlatform.buildRustPackage rec {
>    useFetchCargoVendor = true;
>    cargoHash = "sha256-6aLWkphWLScUz6l0RJj9LmNad6aPxLz2iVxXVOXq7pg=";
>  
> +  patches = [
> +    # Sorts RECORD file in wheel archives to make them deterministic. See: https://github.com/NixOS/nixpkgs/issues/384708
> +    # Remove on next bump https://github.com/PyO3/maturin/pull/2550
> +    ./wheel-deterministic-record.patch

ah yes, now that the patch was merged upstream we can do it like this indeed
