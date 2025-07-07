From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crates-lsp: init at version 0.4.3
Date: Mon, 07 Jul 2025 18:16:10 +0000
Message-ID: <380675.c3046123464@nixpkgs.nixlore.dev>
In-Reply-To: <380675@nixpkgs.nixlore.dev>
References: <380675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380675#issuecomment-3046123464
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380675`
Commit: `eadaaa4ebe918d41b8f77b88199dfd840d67731f`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- crates-lsp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- crates-lsp

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- crates-lsp

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- crates-lsp

---

Error logs: `x86_64-darwin`

crates-lsp
<pre>
---- crates::sparse::tests::get_common_crates stdout ----

thread 'crates::sparse::tests::get_common_crates' panicked at src/crates/cache.rs:56:14:
failed to create crates-lsp .gitignore file.: Os { code: 13, kind: PermissionDenied, message: "Permission denied" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- crates::api::tests::get_common_crates stdout ----

thread 'crates::api::tests::get_common_crates' panicked at src/crates/cache.rs:56:14:
failed to create crates-lsp .gitignore file.: Os { code: 13, kind: PermissionDenied, message: "Permission denied" }

failures:
    crates::api::tests::get_common_crates
    crates::sparse::tests::get_common_crates

test result: FAILED. 5 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--bin crates-lsp`</pre>

---

I'm not exactly sure why x86_64-darwin breaks. If you can't find a fix for it, you might as well mark it broken on that platform.
