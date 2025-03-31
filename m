From: "FraGag" <FraGag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.vadimcn.vscode-lldb: 1.10.0 -> 1.11.4
Date: Mon, 31 Mar 2025 04:54:19 +0000
Message-ID: <383013.rc2020410292@nixpkgs.nixlore.dev>
In-Reply-To: <383013.rc2019990628@nixpkgs.nixlore.dev>
References: <383013@nixpkgs.nixlore.dev> <383013.rc2019990628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383013#discussion_r2020410292
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix
> @@ -17,48 +17,47 @@ let
> [...]
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-7tGX8wt2bb1segoWbBEBwZbznOaAiAyh9i/JC5FKUBU=";
> +  cargoHash = "sha256-Nh4YesgWa1JR8tLfrIRps9TBdsAfilXu6G2/kB08co8=";
> 
> -  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ lldb ];
> +  # Environment variables, based on <https://github.com/vadimcn/codelldb/blob/master/cargo_config.unix.toml>
> +  # The LLDB_* variables are used in adapter/lldb/build.rs.
> +  "CC_${LLVM_TRIPLE}" = "${stdenv.cc}/bin/cc";

Well, `stdenv` here was already overridden to `libcxxStdenv` in `pkgs/applications/editors/vscode/extensions/default.nix`, so these already refer to Clang. I already tried omitting `CC_${LLVM_TRIPLE}` and `CXX_${LLVM_TRIPLE}` with the two `stdenv` overrides in place and it still doesn't work. The error is:

```
g++: error: unrecognized command-line option '-stdlib=libc++'
```

The build script for codelldb's `lldb` crate is passing this option to the C++ compiler assuming it's Clang. Clang recognizes this option but not GCC.

The issue (which I've just now traced) is that if we don't set `CC_${LLVM_TRIPLE}` and `CXX_${LLVM_TRIPLE}`, then the `cc` crate, which is indirectly used by the build script for codelldb's `lldb` crate, will pick the C++ compiler based on the `HOST_CXX` variable, which is set by `cargo-build-hook` using [this value](https://github.com/NixOS/nixpkgs/blob/3c1ae4698778804c49c00d9d15651e0c30cef294/pkgs/build-support/rust/lib/default.nix#L52). The value is derived from `pkgsBuildHost.stdenv.cc`, and the overrides don't apply to _that_ stdenv. On `x86_64-linux`, environment variable `CXX_X86_64_UNKNOWN_LINUX_GNU` is also set, but it looks like `cc` doesn't use it (it looks for `CXX_x86_64-unknown-linux-gnu`, which is what `CXX_${LLVM_TRIPLE}` expands to on `x86_64-linux`, and also for `CXX_x86_64_unknown_linux_gnu`, which has the "wrong" case for its case-sensitive lookup).

`CC_${LLVM_TRIPLE}` is not strictly necessary, since the package doesn't use the C compiler. We could leave it here for consistency with upstream's `cargo_config.unix.toml`, or we could take it away to reduce clutter. `CXX_${LLVM_TRIPLE}` however has to stay. But I think I made a mistake setting `LLVM_TRIPLE` to `stdenv.hostPlatform.config`, I believe it should be `stdenv.buildPlatform.rust.rustcTarget` instead (`buildPlatform` to support cross-compiling, and `rust.rustcTarget` because `config` is not always the correct name for cargo/rustc).
