From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adds CUDA automatic update script and support for CUDA 12.4.1
Date: Fri, 24 May 2024 21:12:29 +0000
Message-ID: <308667.rc1614025541@nixpkgs.nixlore.dev>
In-Reply-To: <308667.patch.6fbd12c2a062@nixpkgs.nixlore.dev>
References: <308667@nixpkgs.nixlore.dev> <308667.patch.6fbd12c2a062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308667#discussion_r1614025541
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-cuda-packages.sh b/maintainers/scripts/update-cuda-packages.sh
> @@ -0,0 +1,189 @@
> [...]
> +
> +# Update CUDA: download and process manifests.
> +nix run github:connorbaker/cuda-redist-find-features -- \
> +    download-manifests \
> +    --log-level DEBUG \
> +    --version "$CUDA_VERSION" \
> +    https://developer.download.nvidia.com/compute/cuda/redist \
> +    ./pkgs/development/cuda-modules/cuda/manifests

I'd say we should package `cuda-redist-find-features` in Nixpkgs (like a normal `src = fetchFromGitHub` package) and use it in the update script accordingly. This would also allow us to remove flake references from the Nixpkgs manual (they currently don't belong there)
