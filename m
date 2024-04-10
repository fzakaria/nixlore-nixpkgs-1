From: "mrozycki" <mrozycki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 2.0.0 -> 2.2.2
Date: Wed, 10 Apr 2024 21:29:40 +0000
Message-ID: <302427.rc1560079010@nixpkgs.nixlore.dev>
In-Reply-To: <302427.patch.92c5e1ddd6fd@nixpkgs.nixlore.dev>
References: <302427@nixpkgs.nixlore.dev> <302427.patch.92c5e1ddd6fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302427#discussion_r1560079010
X-GitHub-Login: mrozycki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/libtorch/prefetch.sh b/pkgs/development/libraries/science/math/libtorch/prefetch.sh
> @@ -6,10 +6,10 @@ set -eou pipefail
> [...]
>  
>  bucket="https://download.pytorch.org/libtorch"
> -CUDA_VERSION=cu116
> +CUDA_VERSION=cu121
>  
>  url_and_key_list=(
> -  "x86_64-darwin-cpu $bucket/cpu/libtorch-macos-${version}.zip libtorch-macos-${version}.zip"
> +  "x86_64-darwin-cpu $bucket/cpu/libtorch-macos-x86_64-${version}.zip libtorch-macos-x86_64-${version}.zip"

```suggestion
  "aarch64-darwin-cpu $bucket/cpu/libtorch-macos-arm64-${version}.zip libtorch-macos-arm64-${version}.zip"
  "x86_64-darwin-cpu $bucket/cpu/libtorch-macos-x86_64-${version}.zip libtorch-macos-x86_64-${version}.zip"
```

You should probably also add aarch64 to the prefetch script
