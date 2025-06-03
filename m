From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: limit no-omit-leaf-frame-pointer to supported platforms
Date: Tue, 03 Jun 2025 19:11:27 +0000
Message-ID: <413673.rc2124699800@nixpkgs.nixlore.dev>
In-Reply-To: <413673.rc2124669875@nixpkgs.nixlore.dev>
References: <413673@nixpkgs.nixlore.dev> <413673.rc2124669875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413673#discussion_r2124699800
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -804,9 +804,21 @@ stdenvNoCC.mkDerivation {
> [...]
> +          && (
> +            targetPlatform.isx86_64
> +            || targetPlatform.isAarch64
> +            || (targetPlatform.isRiscV && (isClang || versionAtLeast ccVersion "15.1"))
> +          );
> +      in
> +      optionalString enable_fp ''
> +        echo " -fno-omit-frame-pointer ${optionalString enable_leaf_fp "-mno-omit-leaf-frame-pointer "}" >> $out/nix-support/cc-cflags-before

IIUC, the derivation contains the generated script. By matching the state pre-PR for the platforms Hydra actually builds, we get a no-diff thus avoiding rebuilds. What matters is the string we're concatenating (i.e. the script), not the output of the script once it's run (which wouldn't change either either scenario).
