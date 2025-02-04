From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tabby
Date: Tue, 04 Feb 2025 13:49:13 +0000
Message-ID: <377950.c2634025831@nixpkgs.nixlore.dev>
In-Reply-To: <377950@nixpkgs.nixlore.dev>
References: <377950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377950#issuecomment-2634025831
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no error when building tabby in nixpkgs (`nix build #tabby`), but there is an error (cmake not installed) when building an OS flake that uses the tabby module.

So I added `cmake` in tabby's nativeBuldInputs and tried with that.

Now I get a new error, which I don't know how to solve:

```
error: builder for '/nix/store/5snbnvhcgp4pafi9yj12rzrwfkiddd98-tabby-0.23.0.drv' failed with exit code 101;
       last 25 log lines:
       >   Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
       >   fatal: not a git repository (or any parent up to mount point /)
       >   Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
       >   CMake Warning at ggml/src/CMakeLists.txt:422 (message):
       >     CUDA not found
       >
       >
       >   -- CUDA host compiler is GNU
       >   CMake Error at ggml/src/CMakeLists.txt:1047 (get_flags):
       >     get_flags Function invoked with incorrect arguments for function named:
       >     get_flags
       >
       >
       >   CMake Warning at common/CMakeLists.txt:30 (message):
       >     Git repository not found; to enable automatic generation of build info,
       >     make sure Git is installed and the project is a Git repository.
       >
       >
       >   thread 'main' panicked at /build/cargo-vendor-dir/cmake-0.1.50/src/lib.rs:1098:5:
       >
       >   command did not execute successfully, got: exit status: 1
       >
       >   build script failed, must exit now
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/5snbnvhcgp4pafi9yj12rzrwfkiddd98-tabby-0.23.0.drv'.

```
