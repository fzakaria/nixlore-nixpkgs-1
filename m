From: "bradylill" <bradylill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: 1.46.3 -> 2.0.0, deno_1: init at 1.46.3
Date: Fri, 11 Oct 2024 18:53:22 +0000
Message-ID: <347484.c2407963226@nixpkgs.nixlore.dev>
In-Reply-To: <347484@nixpkgs.nixlore.dev>
References: <347484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347484#issuecomment-2407963226
X-GitHub-Login: bradylill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**EDIT**:
Looks like this was actually just and issue with direnv and vite not playing nicely together by default. Please disregard. :+1:

### Original comment:

==== Keeping for reference, but please ignore below ====
Thank you!

Just tested this out and one thing I noticed that I was getting a panic with `inotify`.

I tried a non-nix install with `cargo install deno --locked` as per their [instructions](https://docs.deno.com/runtime/getting_started/installation/#download-and-install) and did not get the same issue.

nix: `deno --version`
```
deno 2.0.0 (stable, release, x86_64-unknown-linux-gnu)
v8 12.9.202.13-rusty
typescript 5.6.2
```
non-nix: `deno --version`
```
deno 2.0.0 (stable, release, x86_64-unknown-linux-gnu)
v8 12.9.202.13-rusty
typescript 5.6.2
```
Backtrace:
```
❯ RUST_BACKTRACE=full deno run -A npm:vite@5.4.8

  VITE v5.4.8  ready in 39 ms

  ➜  Local:   http://localhost:5173/
  ➜  Network: use --host to expose
  ➜  press h + enter to show help

============================================================
Deno has panicked. This is a bug in Deno. Please report this
at https://github.com/denoland/deno/issues/new.
If you can reliably reproduce this panic, include the
reproduction steps and re-run with the RUST_BACKTRACE=1 env
var set and include the backtrace in your report.

Platform: linux x86_64
Version: 2.0.0
Args: ["deno", "run", "-A", "npm:vite@5.4.8"]

thread 'main' panicked at /build/deno-2.0.0-vendor.tar.gz/notify/src/inotify.rs:517:32:
called `Result::unwrap()` on an `Err` value: "SendError(..)"
stack backtrace:
   0:     0x55c0a95dec7b - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::h28f16e8528a6973f
   1:     0x55c0a827eaeb - core::fmt::write::h75b6ef8f7aee1a7c
   2:     0x55c0a95f6b88 - std::io::Write::write_fmt::h973b363e3c6dba24
   3:     0x55c0a95dea59 - std::sys_common::backtrace::print::hf04e3a54197b934a
   4:     0x55c0a95d0b10 - std::panicking::default_hook::{{closure}}::hb3640bfc4d36f569
   5:     0x55c0a95d082e - std::panicking::default_hook::h5661f6cd5eb7129d
   6:     0x55c0a81b7ec6 - deno::setup_panic_hook::{{closure}}::hadc85ed785498550
   7:     0x55c0a95d13ab - std::panicking::rust_panic_with_hook::h3a41910ac9040dcc
   8:     0x55c0a95defb2 - std::panicking::begin_panic_handler::{{closure}}::h4a1c04c4ab6c7070
   9:     0x55c0a95def09 - std::sys_common::backtrace::__rust_end_short_backtrace::h21d2f857d4d898b1
  10:     0x55c0a95d0df6 - rust_begin_unwind
  11:     0x55c0a7adf792 - core::panicking::panic_fmt::hbd29354903ebb815
  12:     0x55c0a7adf525 - core::result::unwrap_failed::hcf443243a02c12f7
  13:     0x55c0a93921f4 - <notify::inotify::INotifyWatcher as notify::Watcher>::watch::h0bb70d8e61a063e2
  14:     0x55c0a8c1cd1e - deno_runtime::ops::fs_events::op_fs_events_open::op_fs_events_open::v8_fn_ptr::h40a96102d9329cbe
  15:     0x55c0aa23f276 - Builtins_CallApiCallbackOptimizedNoProfiling

```
Where this is my `flake.nix` file:
```
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/master";
  };

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs =  import nixpkgs { inherit system; config.allowUnfree = true; };
  in
  with pkgs;
  {
    devShells.${system}.default = mkShell {
      packages = [
        deno
      ];
    };
  };
}
```
Is anyone able to reproduce this issue?
