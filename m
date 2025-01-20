From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: 18.0.0 -> 19.0.0
Date: Mon, 20 Jan 2025 13:22:24 +0000
Message-ID: <375175.rc1922397879@nixpkgs.nixlore.dev>
In-Reply-To: <375175.rc1921884472@nixpkgs.nixlore.dev>
References: <375175@nixpkgs.nixlore.dev> <375175.rc1921884472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375175#discussion_r1922397879
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
> @@ -22,37 +23,44 @@ assert blas.implementation == "openblas" && lapack.implementation == "openblas";
> [...]
>      # v16 release (See https://github.com/halide/Halide/commit/09c5d1d19ec8e6280ccbc01a8a12decfb27226ba)
>      # These tests also fail to compile on Darwin because of some missing command line options...
>      "-DWITH_TEST_FUZZ=OFF"
>      # Disable FetchContent for flatbuffers and use the version from nixpkgs instead
> -    "-DFLATBUFFERS_USE_FETCHCONTENT=OFF"
> -    "-DPYBIND11_USE_FETCHCONTENT=OFF"
> +    "-DHalide_USE_FETCHCONTENT=OFF"
> +    "-DHalide_WASM_BACKEND=OFF"

Nevermind the cross build, it is broken due to the build tool `binary2cpp` being compiled for the host.
Please add `meta.broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform`.
