From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] turbo-unwrapped: 2.5.3 -> 2.5.4
Date: Tue, 15 Jul 2025 20:37:00 +0000
Message-ID: <425234.c3075524606@nixpkgs.nixlore.dev>
In-Reply-To: <425234@nixpkgs.nixlore.dev>
References: <425234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425234#issuecomment-3075524606
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turbo needs at least Rust 1.87 now, so this can't be (easily) backported

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 425234`
Commit: `82a516c05836c9341bcde85661aceee5910a36da`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- gitbutler
- modrinth-app
- modrinth-app-unwrapped
- turbo
- turbo-unwrapped

---

Error logs: `x86_64-linux`

turbo-unwrapped
<pre>   Compiling turborepo-fs v0.1.0 (/build/source/crates/turborepo-fs)
   Compiling turborepo-process v0.1.0 (/build/source/crates/turborepo-process)
   Compiling globwatch v0.1.0 (/build/source/crates/turborepo-globwatch)
error[E0658]: use of unstable library feature `extract_if`: recently added
   --> crates/turborepo-globwatch/src/lib.rs:216:38
    |
216 | ...                   .extract_if(.., |p| p.starts_with(flush_dir.as_path()))
    |                        ^^^^^^^^^^
    |
    = note: see issue #43244 <https://github.com/rust-lang/rust/issues/43244> for more information
    = help: add `#![feature(extract_if)]` to the crate attributes to enable
    = note: this compiler was built on 2025-03-31; consider upgrading it if it is out of date

For more information about this error, try `rustc --explain E0658`.
   Compiling swc_ecma_parser v0.149.1
   Compiling swc_ecma_visit v0.104.8
   Compiling tokio-tungstenite v0.21.0
   Compiling turborepo-microfrontends v0.1.0 (/build/source/crates/turborepo-microfrontends)
error: could not compile `globwatch` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
