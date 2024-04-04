From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Thu, 04 Apr 2024 14:15:56 +0000
Message-ID: <301416.rc1551774908@nixpkgs.nixlore.dev>
In-Reply-To: <301416.rc1551569520@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.rc1551569520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1551774908
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/ON-CROSS-COMPILATION.md b/pkgs/development/cuda-modules/ON-CROSS-COMPILATION.md
> @@ -0,0 +1,94 @@
> [...]
> +benefits, only drawbacks, to using or maintaining the CUDA Toolkit runfile
> +installer in Nixpkgs.
> +
> +### Problem
> +
> +As the only way to cross-compile CUDA software, further work on
> +cross-compilation would necessitate packaging the Debian CUDA Toolkit installers
> +-- a highly non-trivial task. Beyond the difficulties inherent in repackaging a

Superficially, I can say there's something going on with `host-*` and `target-*` subdirectories present in the CUDA Toolkit (of all kinds, I believe, cross or not).

In the non-cross CUDA Toolkit, on `x86_64-linux` (that's the NixOS system name) there will be a `host-linux-x64` and `target-linux-x64` subdirectory in the root of the CUDA Toolkit.

In the cross compilation CUDA Toolkit, the values might well be something like `host-linux-x64` with `target-linux-sbsa` (ARM servers) or `target-linux-aarch64` (Jetson devices).

I'd have to spin up an Ubuntu system to install the cross-compilation version of the CUDA Toolkit and trace through the flow of CMake to see how it's driving cross-compilation.

I fear that beyond the presence of these host and target directories, the binaries in the cross-compilation version of the CUDA Toolkit are different from those offered in the redistributables -- though I haven't done any sort of analysis on the individual binaries themselves, I worry they're compiled differently from NVIDIA's sources in such a way that we cannot mimic the changes necessary for cross-compilation in an ad-hoc manner.

At any rate, it would require more time than I'm able to allocate.
