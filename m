From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.llvm.libc
Date: Thu, 02 Jan 2025 10:37:08 +0000
Message-ID: <368672.c2567567847@nixpkgs.nixlore.dev>
In-Reply-To: <368672@nixpkgs.nixlore.dev>
References: <368672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368672#issuecomment-2567567847
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be something fishy here:

https://github.com/NixOS/nixpkgs/blob/4f0dadbf38ee4cf4cc38cbc232b7708fddf965bc/pkgs/development/rocm-modules/6/llvm/stage-2/rstdenv.nix#L14

I think `libcxx-cxxflags` only gets populated in the wrapper if `libcxx` is null or `lib.isLLVM` is true...

https://github.com/NixOS/nixpkgs/blob/4f0dadbf38ee4cf4cc38cbc232b7708fddf965bc/pkgs/build-support/cc-wrapper/default.nix#L596-L599

...but `runtimes` isn't a proper `libcxx` derivation:

https://github.com/NixOS/nixpkgs/blob/4f0dadbf38ee4cf4cc38cbc232b7708fddf965bc/pkgs/development/rocm-modules/6/llvm/stage-1/runtimes.nix#L1-L32

I don't understand enough to be sure, but `libcxx = runtimes;` feels like a bit of a hack to me. But just manually adding an `isLLVM` attribute to `runtimes` fixes the issue, so I will submit that as a workaround for now.

Edit: Opened #370180.
