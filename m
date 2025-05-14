From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Wed, 14 May 2025 08:05:19 +0000
Message-ID: <406531.rc2088330796@nixpkgs.nixlore.dev>
In-Reply-To: <406531.rc2087725218@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.rc2087725218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2088330796
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/backendStdenv.nix b/pkgs/development/cuda-modules/packages/backendStdenv.nix
> @@ -1,32 +1,154 @@
> -# Exposed as cudaPackages.backendStdenv.
> -# This is what nvcc uses as a backend,
> -# and it has to be an officially supported one (e.g. gcc11 for cuda11).
> -#
> -# It, however, propagates current stdenv's libstdc++ to avoid "GLIBCXX_* not found errors"
> -# when linked with other C++ libraries.
> -# E.g. for cudaPackages_11_8 we use gcc11 with gcc12's libstdc++

I felt the comment block should be attached to the actual definition of `backendStdenv` since the file is longer now
