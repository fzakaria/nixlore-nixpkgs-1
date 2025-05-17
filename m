From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: Fix buffer overflow issue
Date: Sat, 17 May 2025 13:45:18 +0000
Message-ID: <407963.rc2094126896@nixpkgs.nixlore.dev>
In-Reply-To: <407963.patch.80c842b5a8b7@nixpkgs.nixlore.dev>
References: <407963@nixpkgs.nixlore.dev> <407963.patch.80c842b5a8b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407963#discussion_r2094126896
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
> @@ -43,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
>      #
>      # https://github.com/NixOS/nixpkgs/pull/402318#issuecomment-2881163359
>      ./32-bit-time_t.patch
> +
> +    # Backported fix for a buffer overflow issue. Should be removed with the next version bump.
> +    # https://github.com/file/file/commit/b3384a1fbfa1fee99986e5750ab8e700de4f24ad.patch
> +    ./fix-stack-overrun.patch

Please use `fetchpatch`. See https://github.com/NixOS/nixpkgs/tree/master/pkgs#patches
