From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.10.7 -> 0.11.5; stalwart-mail.webadmin: 0.1.20 -> 0.1.24
Date: Mon, 27 Jan 2025 13:14:04 +0000
Message-ID: <377252.c2615732566@nixpkgs.nixlore.dev>
In-Reply-To: <377252@nixpkgs.nixlore.dev>
References: <377252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377252#issuecomment-2615732566
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stalwart-mail builds fine but a (new) test fails:
```
failures:

---- smtp::lookup::sql::lookup_sql stdout ----
thread 'smtp::lookup::sql::lookup_sql' panicked at tests/src/smtp/lookup/sql.rs:112:47:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- directory::oidc::oidc_directory stdout ----
thread 'directory::oidc::oidc_directory' panicked at tests/src/lib.rs:54:13:
Errors: {
    "directory.postgresql.store": Build {
        error: "Directory references a non-existent store \"postgresql\"",
    },
    "directory.sqlite.store": Build {
        error: "Directory references a non-existent store \"sqlite\"",
    },
    "directory.mysql.store": Build {
        error: "Directory references a non-existent store \"mysql\"",
    },
}


failures:
    directory::oidc::oidc_directory
    smtp::lookup::sql::lookup_sql

test result: FAILED. 48 passed; 2 failed; 5 ignored; 0 measured; 20 filtered out; finished in 7.05s
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 377252`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- stalwart-cli
- stalwart-mail
