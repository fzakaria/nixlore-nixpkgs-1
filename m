From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bandcamp-collection-downloader: init at 0-unstable-2024-10-29 (fe8a98d9)
Date: Sun, 20 Apr 2025 08:55:20 +0000
Message-ID: <398719.rc2051673604@nixpkgs.nixlore.dev>
In-Reply-To: <398719.patch.194b153c033e@nixpkgs.nixlore.dev>
References: <398719@nixpkgs.nixlore.dev> <398719.patch.194b153c033e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398719#discussion_r2051673604
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bandcamp-collection-downloader/package.nix b/pkgs/by-name/ba/bandcamp-collection-downloader/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "bandcamp-collection-downloader";
> +  version = "0-unstable-2024-10-29";
> +
> +  nativeBuildInputs = [
> +    gradle
> +    makeWrapper
> +  ];

can you move `nativeBuildInputs` to be below `src`/`mitmCache`? generally `src` is the first thing after pname/version. [nixpkgs-hammering](https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/attribute-ordering.md) documents the complete ordering but the remaining attributes mostly aren't so strict.
