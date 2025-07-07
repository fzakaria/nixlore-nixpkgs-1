From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui{,-beta}: Re-enable Wayland support
Date: Mon, 07 Jul 2025 16:55:43 +0000
Message-ID: <422792.c3045925025@nixpkgs.nixlore.dev>
In-Reply-To: <422792@nixpkgs.nixlore.dev>
References: <422792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422792#issuecomment-3045925025
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I imagine the reason it has been working for you is because of XWayland running on the system. Even if the main app/Electron is going through Ozone (ie the toplevel, so `xeyes` wouldn't show anything either), `arboard` does its own dynamic lookup of an X11 or Wayland socket independent of the connection the GUI has made. If the `wayland-data-control` crate feature is enabled it will prefer Wayland but fallback to X11 if it doesn't detect the supported features.

Mutter auto-launches Xwayland. I conducted a very low effort test minutes before my next meeting:
- Run 1Password (certainly going through Ozone, not an X11 client, verified w/ `xlsclients`).
- Copy from 1Password, paste into some other Wayland app (in this case Ghostty): :heavy_check_mark: works
- :skull:  Kill Xwayland
- Copy from 1Password, paste into [...]: :x: does not work
- Copy from some other app (Ghostty, Firefox); paste into 1Password: :heavy_check_mark: works.

Running 1Password with extra logging also shows that it fails to access the clipboard when Xwayland is not running (see below).  But pasting into 1P works as reported, without any drama in the logs.

### Copy from 1P after killing Xwayland
```
ERROR 2025-07-07T16:52:24.881+00:00 [1P] AppError at /builds/dev/core/core/service/op-service-field-action/src/lib.rs:388:13
SettingClipboard(ClipboardError(Unknown error while interacting with the clipboard: The clipboard handler thread seems to have stopped. Logging messages may reveal the cause. (See the `log` crate.)))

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

(node:135751) UnhandledPromiseRejectionWarning: Error: SettingClipboard(ClipboardError(Unknown error while interacting with the clipboard: The clipboard handler thread seems to have stopped. Logging messages may reveal the cause. (See the `log` crate.)))
(Use `1password --trace-warnings ...` to show where the warning was created)
(node:135751) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 2)
```
