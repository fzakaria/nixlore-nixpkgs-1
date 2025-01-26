From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.nsight_systems: fix autoPatchelf errors (and more)
Date: Sun, 26 Jan 2025 19:03:40 +0000
Message-ID: <355470.rc1929844427@nixpkgs.nixlore.dev>
In-Reply-To: <355470.patch.1adb3c491512@nixpkgs.nixlore.dev>
References: <355470@nixpkgs.nixlore.dev> <355470.patch.1adb3c491512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355470#discussion_r1929844427
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
> @@ -328,8 +331,11 @@ filterAndCreateOverrides {
>          prevAttrs.postPatch or ""
>          + ''
>            for path in $rmPatterns; do
> -            rm -r "$path"
> +            rm -r $path

why get rid of double quotes? shouldn't they be included to prevent https://www.shellcheck.net/wiki/SC2086?
