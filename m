From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: add documentation on cross-compilation
Date: Wed, 10 Apr 2024 14:28:24 +0000
Message-ID: <303122.c2047709253@nixpkgs.nixlore.dev>
In-Reply-To: <303122@nixpkgs.nixlore.dev>
References: <303122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303122#issuecomment-2047709253
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specific comments and points to address, from #301416.

A superficial analysis of the differences between redistributables and the CUDA Toolkit run file/Debian installer:

> Superficially, I can say there's something going on with `host-*` and `target-*` subdirectories present in the CUDA Toolkit (of all kinds, I believe, cross or not).
>
> In the non-cross CUDA Toolkit, on `x86_64-linux` (that's the NixOS system name) there will be a `host-linux-x64` and `target-linux-x64` subdirectory in the root of the CUDA Toolkit.
>
> In the cross compilation CUDA Toolkit, the values might well be something like `host-linux-x64` with `target-linux-sbsa` (ARM servers) or `target-linux-aarch64` (Jetson devices).
>
> I'd have to spin up an Ubuntu system to install the cross-compilation version of the CUDA Toolkit and trace through the flow of CMake to see how it's driving cross-compilation.
>
> I fear that beyond the presence of these host and target directories, the binaries in the cross-compilation version of the CUDA Toolkit are different from those offered in the redistributables -- though I haven't done any sort of analysis on the individual binaries themselves, I worry they're compiled differently from NVIDIA's sources in such a way that we cannot mimic the changes necessary for cross-compilation in an ad-hoc manner.
>
> At any rate, it would require more time than I'm able to allocate.
>
> @ConnorBaker in https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1551774908

Cross-packages should be a subset of the native packages:

> Hmmm, I'm not entirely sure why these issues are cropping up, seems to be related to the `targets/` directory symlinks.
>
> The binaries are the same, they are built once per platform/version and then packaged into each format; some formats (Conda and Python wheels) involve `patchelf`.
>
> I would expect the "binary archive" tarballs, Debian packages, and RPM packages to be bit-identical.
>
> The cross-packages are more-or-less a subset of the native packages; some libraries provide stub files, while others use the native runtime.
>
> @kmittman in https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1556084671

On future approaches to a minimum working example:

> We really should (have) start(ed) with an MWE: piecing together an nvcc derivation sufficient to run `nvcc` directly on a single file (saxpy but without cmake), manually copying stuff from archives for different systems, without hooks or much automation
>
> @SomeoneSerge in https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1558575644
