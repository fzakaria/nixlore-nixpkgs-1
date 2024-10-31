From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf-linux: Fix build for latest python 3s
Date: Thu, 31 Oct 2024 00:42:41 +0000
Message-ID: <352132.rc1823634426@nixpkgs.nixlore.dev>
In-Reply-To: <352132.patch.80749a43373c@nixpkgs.nixlore.dev>
References: <352132@nixpkgs.nixlore.dev> <352132.patch.80749a43373c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352132#discussion_r1823634426
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/perf/default.nix b/pkgs/os-specific/linux/kernel/perf/default.nix
> @@ -143,7 +143,8 @@ stdenv.mkDerivation {
>    ++ lib.optional withZstd zstd
>    ++ lib.optional withLibcap libcap
>    ++ lib.optional (lib.versionAtLeast kernel.version "5.8") libpfm
> -  ++ lib.optional (lib.versionAtLeast kernel.version "6.0") python3.pkgs.setuptools;
> +  ++ lib.optional (lib.versionAtLeast kernel.version "6.0") python3.pkgs.setuptools
> +  ++ lib.optional (lib.versionAtLeast python3.version "3.12") python3.pkgs.distutils; # Python 3.12 no longer includes distutils

Please add `lib.versionOlder kernel.version "6.0"` as a predicate, as newer kernels don't need it any more.
