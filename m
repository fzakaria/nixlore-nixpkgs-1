From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fex: 2503 -> 2504
Date: Sun, 06 Apr 2025 08:43:48 +0000
Message-ID: <396450.rc2030083816@nixpkgs.nixlore.dev>
In-Reply-To: <396450.patch.33ff0f4bec53@nixpkgs.nixlore.dev>
References: <396450@nixpkgs.nixlore.dev> <396450.patch.33ff0f4bec53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396450#discussion_r2030083816
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -50,6 +50,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: rec {
>      "-DUSE_LINKER=lld"
>      "-DENABLE_LTO=True"
>      "-DENABLE_ASSERTIONS=False"
> +    (lib.cmakeFeature "OVERRIDE_VERSION" finalAttrs.version)

You should also remove the `gitMinimal` dependency, as my original commit did: https://github.com/NixOS/nixpkgs/pull/374694/commits/011e3cfea9c900c4074de79b9ea0cfed626c6352
