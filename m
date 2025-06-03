From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: limit no-omit-leaf-frame-pointer to supported platforms
Date: Tue, 03 Jun 2025 19:13:08 +0000
Message-ID: <413673.rc2124705324@nixpkgs.nixlore.dev>
In-Reply-To: <413673.rc2124668041@nixpkgs.nixlore.dev>
References: <413673@nixpkgs.nixlore.dev> <413673.rc2124668041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413673#discussion_r2124705324
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -804,9 +804,21 @@ stdenvNoCC.mkDerivation {
> [...]
> +      let
> +        enable_fp = !targetPlatform.isx86_32;
> +        enable_leaf_fp =
> +          enable_fp
> +          && (
> +            targetPlatform.isx86_64
> +            || targetPlatform.isAarch64
> +            || (targetPlatform.isRiscV && (isClang || versionAtLeast ccVersion "15.1"))

PTAL.
