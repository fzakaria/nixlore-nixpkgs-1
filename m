From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zellij startup issue
Date: Tue, 03 Dec 2024 08:40:31 +0000
Message-ID: <361375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361375
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

zellij exits prematurely with:
```log
Error occurred in server:

  × Thread 'async-std/runtime' panicked.
  ├─▶ At /build/zellij-0.41.2-vendor.tar.gz/
wasmtime/src/runtime/code_memory.rs:264:51
  ╰─▶ Failed pipeline flush: Os { code: 38,
kind: Unsupported, message: "Function not im
plemented" }

      Panic backtrace:
         0: <zellij_utils::errors::not_wasm:
:Panic as core::fmt::Display>::fmt
         1: miette::handlers::graphical::Gra
phicalReportHandler::render_causes
         2: zellij_utils::errors::not_wasm::
fmt_report
         3: zellij_utils::errors::not_wasm::
handle_panic
         4: std::panicking::rust_panic_with_
hook
         5: std::panicking::begin_panic_hand
ler::{{closure}}
         6: std::sys::backtrace::__rust_end_
short_backtrace
         7: rust_begin_unwind
         8: core::panicking::panic_fmt
         9: core::result::unwrap_failed
        10: wasmtime::runtime::code_memory::
CodeMemory::publish
        11: core::ops::function::FnOnce::cal
l_once
        12: zellij_server::plugins::plugin_l
oader::PluginLoader::compile_module
        13: <async_std::task::builder::Suppo
rtTaskLocals<F> as core::future::future::Fut
ure>::poll
        14: async_task::raw::RawTask<F,T,S>:
:run
        15: async_global_executor::threading
::thread_main_loop
        16: std::sys::backtrace::__rust_begi
n_short_backtrace
        17: core::ops::function::FnOnce::cal
l_once{{vtable.shim}}
        18: std::sys::pal::unix::thread::Thr
ead::new::thread_start
        19: start_thread
        20: thread_start

  help: If you are seeing this message, it m
eans that something went wrong.

        -> To get additional information, ch
eck the log at: /data/data/com.termux.nix/fi
les/usr/tmp/zellij-10289/zellij-log/zellij.l
og
        -> To see a backtrace next time, rep
roduce the error with: RUST_BACKTRACE=1 zell
ij [...]
        -> To help us fix this, please open
an issue: https://github.com/zellij-org/zell
ij/issues
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. aarch64-linux
2. nix run github:nixos/nixpkgs/62c435d93bf046a5396f3016472e8f7c8e2aed65#zellij

## Expected behavior

zellij session is started and running.

## Screenshots

## Additional context

Here is what [upstream](https://github.com/zellij-org/zellij/issues/3829) says.

Concerns versions currently packaged in 24.11 and unstable (i. e. https://github.com/NixOS/nixpkgs/tree/ac35b104800bff9028425fec3b6e8a41de2bbfff and https://github.com/NixOS/nixpkgs/tree/62c435d93bf046a5396f3016472e8f7c8e2aed65)

Version packaged in https://github.com/NixOS/nixpkgs/tree/7e1ca67996afd8233d9033edd26e442836cc2ad6 runs flawlessly.

## Metadata

- lib.version: 24.05.20241127.0c5b4ec
- system: `"aarch64-linux"`
- host os: `Linux 4.4.111-21427293`
- single user: yes

## Notify maintainers

@therealansh @_0x4A6F @abbe @pyrox0

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361375
