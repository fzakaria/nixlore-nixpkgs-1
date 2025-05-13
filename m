From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tbb_2021_11_0: fix static builds
Date: Tue, 13 May 2025 17:39:26 +0000
Message-ID: <405670.rc2087341893@nixpkgs.nixlore.dev>
In-Reply-To: <405670.patch.eefc201f6665@nixpkgs.nixlore.dev>
References: <405670@nixpkgs.nixlore.dev> <405670.patch.eefc201f6665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405670#discussion_r2087341893
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -50,6 +50,9 @@ stdenv.mkDerivation rec {
>        url = "https://patch-diff.githubusercontent.com/raw/uxlfoundation/oneTBB/pull/1696.patch";
>        hash = "sha256-yjX2FkOK8bz29a/XSA7qXgQw9lxzx8VIgEBREW32NN4=";
>      })
> +    # Fix Threads::Threads target for static from https://github.com/oneapi-src/oneTBB/pull/1248
> +    # This is a conflict-resolved cherry-pick of the above PR to due to formatting differences.
> +    ./patches/fix-cmake-threads-threads-target-for-static.patch

[nit] we don't usually use a subdirectory
