From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onagre: wrap with x11 libraries
Date: Thu, 22 Feb 2024 23:07:40 +0000
Message-ID: <290409.c1960487696@nixpkgs.nixlore.dev>
In-Reply-To: <290409@nixpkgs.nixlore.dev>
References: <290409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290409#issuecomment-1960487696
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 290409` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- onagre

It builds but the runtime error persists
```
nixpkgs-review/pr-290409
❯ ./results/onagre/bin/onagre
Failed to parse theme:
Failed to open config file
Failing back to default theme
thread 'main' panicked at src/app/subscriptions/pop_launcher.rs:78:14:
called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
nixpkgs-review/pr-290409
❯ ./results/onagre/bin/.onagre-wrapped
Failed to parse theme:
Failed to open config file
Failing back to default theme
thread 'main' panicked at /build/cargo-vendor-dir/winit-0.26.1/src/platform_impl/linux/mod.rs:619:9:
Failed to initialize any backend! Wayland status: NoCompositorListening X11 status: LibraryOpenError(OpenError { kind: Library, detail: "opening library failed (libX11.so.6: cannot open shared object file: No such file or directory); opening library failed (libX11.so: cannot open shared object file: No such file or directory)" })
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
