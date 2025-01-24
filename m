From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.nsight_systems: fix autoPatchelf errors (and more)
Date: Fri, 24 Jan 2025 18:40:11 +0000
Message-ID: <355470.rc1929096345@nixpkgs.nixlore.dev>
In-Reply-To: <355470.patch.1adb3c491512@nixpkgs.nixlore.dev>
References: <355470@nixpkgs.nixlore.dev> <355470.patch.1adb3c491512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355470#discussion_r1929096345
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
> @@ -328,8 +331,11 @@ filterAndCreateOverrides {
> [...]
>          + ''
>            for path in $rmPatterns; do
> -            rm -r "$path"
> +            rm -r $path
>            done
> +        ''
> +        + ''
> +          patchShebangs nsight-systems

Am I missing something, or could this just be combined into one multi-line string instead of concatenating two multi-line strings?
