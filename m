From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui{,-beta}: Re-enable Wayland support
Date: Thu, 28 Aug 2025 22:25:31 +0000
Message-ID: <422792.c3235129638@nixpkgs.nixlore.dev>
In-Reply-To: <422792@nixpkgs.nixlore.dev>
References: <422792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422792#issuecomment-3235129638
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using niri, without xwayland-satellite. But I think this is an interesting test case.

I can start 1password (not beta package) by running "1password". But as soon as I press copy, it seems to fail:
```
ERROR 2025-08-28T22:17:40.651+00:00 [1P] AppError at /builds/dev/core/core/service/op-service-field-action/src/lib.rs:388:13
OpeningClipboard(ClipboardError(An unknown error occurred during a clipboard operation))

Stack backtrace:
   0: op_service_field_action::field_action::{{closure}}
   1: op_app::app::backend::<impl op_app::app::App>::invoke_external::{{closure}}
   2: <op_invocation::WithCallback<F> as core::future::future::Future>::poll
   3: tokio::runtime::task::raw::poll
   4: tokio::runtime::scheduler::multi_thread::worker::Context::run_task
   5: tokio::runtime::scheduler::multi_thread::worker::run
   6: tokio::runtime::task::raw::poll
   7: std::sys::backtrace::__rust_begin_short_backtrace
   8: core::ops::function::FnOnce::call_once{{vtable.shim}}
   9: std::sys::pal::unix::thread::Thread::new::thread_start
  10: start_thread
  11: __clone3

(node:2119590) UnhandledPromiseRejectionWarning: Error: OpeningClipboard(ClipboardError(An unknown error occured during a clipboard operation))
(node:2119590) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 4)
```
OK, lets try 1password-gui-beta now.

Copying to Firefox window works fine. Select text + Ctrl+C or click copy button in 1password. Can Ctrl-V or middle mouse click in Firefox.

Copying from Firefox window works fine. Have to Crtl-C to copy in Firefox, highlighting the text is not sufficient.
