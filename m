From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] komac: 2.2.1 -> 2.5.0 + add HeitorAugustoLN as a maintainer
Date: Wed, 24 Jul 2024 13:42:04 +0000
Message-ID: <329482.c2247970771@nixpkgs.nixlore.dev>
In-Reply-To: <329482@nixpkgs.nixlore.dev>
References: <329482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329482#issuecomment-2247970771
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I would add linux dependecies to darwin as well, but I don't have a mac to test if it is needed, as of now.
> 
> Thanks for your consideration!
> 
> At least I can't display the version with `nix run github:HeitorAugustoLN/nixpkgs/komac-2.3.0#komac -- --version` in my x86_64-darwin
> 
> ```
> > nix run github:HeitorAugustoLN/nixpkgs/komac-2.3.0#komac -- --version
> error: builder for '/nix/store/ywywsjf690ihp9jva4w5fr0ia8m6bpgq-komac-2.3.0.drv' failed with exit code 101;
>        last 25 log lines:
>        >   cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_apple_darwin
>        >   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
>        >   cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
>        >   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-apple-darwin
>        >   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_apple_darwin
>        >   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
>        >   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
>        >
>        >   --- stderr
>        >   thread 'main' panicked at /private/tmp/nix-build-komac-2.3.0.drv-0/cargo-vendor-dir/zstd-sys-2.0.11+zstd.1.5.6/build.rs:47:10:
>        >   Can't probe for zstd in pkg-config: Could not run `PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd`
>        >   The pkg-config command could not be found.
>        >
>        >   Most likely, you need to install a pkg-config package for your OS.
>        >   Try `brew install pkg-config` if you have Homebrew.
>        >
>        >   If you've already installed it, ensure the pkg-config command is one of the
>        >   directories in the PATH environment variable.
>        >
>        >   If you did not expect this build to link to a pre-installed system library,
>        >   then check documentation of the zstd-sys crate for an option to
>        >   build the library from source, or disable features or dependencies
>        >   that require pkg-config.
>        >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
>        > warning: build failed, waiting for other jobs to finish...
>        For full logs, run 'nix log /nix/store/ywywsjf690ihp9jva4w5fr0ia8m6bpgq-komac-2.3.0.drv'.
> ```
> 
> I'm not actively using this old machine, so how about dropping Darwin support since this PR?
> 
> ```nix
>     platforms = platforms.linux;
> ```

I don't think dropping darwin support is necessary.
