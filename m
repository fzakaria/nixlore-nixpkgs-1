From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine nvenc error `Cannot load libcuda.so.1`, defaulting to software encoding
Date: Sun, 10 Dec 2023 01:27:39 +0000
Message-ID: <272221.c1848816792@nixpkgs.nixlore.dev>
In-Reply-To: <272221@nixpkgs.nixlore.dev>
References: <272221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272221#issuecomment-1848816792
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! The `libcuda.so` refers to nvidia's "userspace driver" library, which does not work unless it matches exactly the version of the kernel module loaded at boot time. This is why it comes from the `nvidia_x11` package. We never link `nvidia_x11` directly because that's useless on any machine that doesn't run the exact same kernel. This is more or less just a choice made by nvidia

This is why we link `libcuda.so` impurely using the `addDriverRunpath` hook (`addOpenGLRunpath` is the legacy name). What this does is it adds a record in the binaries' headers for the dynamic linker to look the dependencies up in one additional "impure" location (currently it's `/run/opengl-driver/lib`) where NixOS deploys its userspace drivers at runtime. On FHS distributions (e.g. Ubuntu) one would have to just use an extra tool to help the dynamic linker locate the host system's driver (e.g. https://github.com/numtide/nix-gl-host).

The `config.cudaSupport` option refers to Nixpkgs instead and it does not handle the driver. What it does, roughly, is it tells Nixpkgs to enable building the CUDA kernels even when they're optional. E.g. `(import nixpkgs {}).python3Packages.torch` can't use CUDA even if you have the driver, because you need to build the kernels and link some of the cudatoolkit's libraries. For that you use `(import nixpkgs { config.cudaSupport = true; }).python3Packages.torch`.
