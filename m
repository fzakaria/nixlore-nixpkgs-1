From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support: cc-wrapper.sh not detecting c++ files by extension
Date: Fri, 03 Jan 2025 12:56:42 +0000
Message-ID: <357527.c2569182538@nixpkgs.nixlore.dev>
In-Reply-To: <357527@nixpkgs.nixlore.dev>
References: <357527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357527#issuecomment-2569182538
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that 8e3b8e080571ee2c8a2bf6c31a4f10b093547d93 `pkgs/build-support: cc-wrapper.sh not detecting c++ files by extension` broke `firefox` build in `staging` as:

```
$ nix build --no-link -f. firefox -L
...
firefox-unwrapped>  0:19.44(B checking the wasm C++ linker can find wasi libraries...(B(B
firefox-unwrapped>  0:19.44(B DEBUG: Creating `/build/conftestolmlqq1v.cpp` with content:(B(B
firefox-unwrapped>  0:19.44(B DEBUG: | int(B(B
firefox-unwrapped>  0:19.44(B DEBUG: | main(void)(B(B
firefox-unwrapped>  0:19.44(B DEBUG: | {(B(B
firefox-unwrapped>  0:19.44(B DEBUG: |(B(B
firefox-unwrapped>  0:19.44(B DEBUG: |   ;(B(B
firefox-unwrapped>  0:19.44(B DEBUG: |   return 0;(B(B
firefox-unwrapped>  0:19.44(B DEBUG: | }(B(B
firefox-unwrapped>  0:19.44(B DEBUG: Executing: `/nix/store/hc02rmqkpq1py5mjvsf90j8ly8dyn6k9-wasm32-unknown-wasi-clang-wrapper-19.1.6/bin/wasm32-unknown-wasi-c++ /build/conftestolmlqq1v.cpp --sysroot=/nix/store/s70hvdpvbwrknhwaz30pi5xhwb0g0d0p-wasi-sysroot`(B(B
firefox-unwrapped>  0:19.44(B DEBUG: The command returned non-zero exit status 1.(B(B
firefox-unwrapped>  0:19.44(B DEBUG: Its error output was:(B(B
firefox-unwrapped>  0:19.44(B DEBUG: | wasm-ld: error: unable to find library -lc(B(B
firefox-unwrapped>  0:19.44(B DEBUG: | clang++: error: linker command failed with exit code 1 (use -v to see invocation)(B(B
firefox-unwrapped>  0:19.44(B ERROR: Cannot find wasi libraries or problem with the wasm linker. Please fix the problem. Or build with --without-wasm-sandboxed-libraries.(B(B
firefox-unwrapped> *** Fix above errors and then restart with "./mach build"
```
