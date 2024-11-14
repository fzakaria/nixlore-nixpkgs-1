From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.llvm: Drop dependency on target through libbfd
Date: Thu, 14 Nov 2024 17:08:06 +0000
Message-ID: <355532.r2436709875@nixpkgs.nixlore.dev>
In-Reply-To: <355532@nixpkgs.nixlore.dev>
References: <355532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355532#pullrequestreview-2436709875
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The default value of `enableGoldPlugin` will need adjusting (to `true`, presumably) to accomplish the intended result of this PR.

To achieve the final goal of a target‐independent Clang we will also have to decide what to do about the `nostdlibinc` patch. We could make it conditional on the target inside the patch rather than outside, but currently it just hacks into command‐line parsing where I don’t believe that information is yet reliably available, so it would likely need moving deeper into LLVM internals. Pinging @reckenrode, since AIUI he was of the opinion that the patch is working around the wrong thing.

Frankly I think we could just move that flag back to the wrapper: I believe the problem it fixes is that an unwrapped `libcxxStdenv` Clang picks up `libstdc++` headers, but (a) it is expected that unwrapped compilers may not have all the necessary flags to integrate with Nix libraries and (b) it is normal on other distros to have to specify a flag to Clang when you want a C++ library other than the system’s default. Ideally, perhaps, we could make it so that Clang does not default to either of `libstdc++` or `libc++` regardless of platform, and requires a C++ library to be explicitly specified when compiling C++. I am not sure if that is a configuration knob they expose or not.

Though with that said, 1e26d33371a4a7238a644c49ddae49a4009c927f says that there was a problem with the *wrapped* Clang without the patch, so I don’t know.
