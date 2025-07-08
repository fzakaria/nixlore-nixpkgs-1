From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse: fix macOS build
Date: Tue, 08 Jul 2025 02:37:50 +0000
Message-ID: <422978.rc2191357897@nixpkgs.nixlore.dev>
In-Reply-To: <422978.rc2191339736@nixpkgs.nixlore.dev>
References: <422978@nixpkgs.nixlore.dev> <422978.rc2191339736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422978#discussion_r2191357897
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
> @@ -113,7 +113,6 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
>        "-DENABLE_TESTS=OFF"
>        "-DENABLE_DELTA_KERNEL_RS=0"
>        "-DCOMPILER_CACHE=disabled"
> -      "-DENABLE_EMBEDDED_COMPILER=ON"

https://github.com/ClickHouse/ClickHouse/blob/5a9536cbc73ccbc9f5b3a7ac317906ba288571ef/contrib/llvm-project-cmake/CMakeLists.txt#L4

It is disabled by default for macOS, but enabled for Linux. By removing this CMake parameter we're restoring this behavior.
