From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix building with llvm
Date: Sun, 23 Jun 2024 05:12:27 +0000
Message-ID: <320432.c2184546685@nixpkgs.nixlore.dev>
In-Reply-To: <320432@nixpkgs.nixlore.dev>
References: <320432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320432#issuecomment-2184546685
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, weird. it links two different c++ runtimes. not clear why it is complaining about the libLLVM symbols tho. 

> $ ldd /tmp/nix-build-rustc-aarch64-unknown-linux-gnu-1.78.0.drv-2/rustc-1.78.0-src/build/aarch64-unknown-linux-gnu/stage0-rustc/aarch64-unknown-linux-gnu/release/librustc_driver.so
> 	libstd-c050d4df7a3d7ebf.so => not found

what is this?

> 	libc++.so.1 => /nix/store/xp3gv9y8vafinrw54nnk3h3xdwmacgnx-libcxx-aarch64-unknown-linux-gnu-18.1.7/lib/libc++.so.1 (0x0000ffff84310000)

one c++ run time

> 	libstdc++.so.6 => /nix/store/fhwb7ciggg1prl74bahcg36r5bhnkza1-gcc-13.3.0-lib/lib/libstdc++.so.6 (0x0000ffff83aa0000)

two c++ runtimes
