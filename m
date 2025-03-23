From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] turbo: 2.3.3 -> 2.4.2
Date: Sun, 23 Mar 2025 20:18:26 +0000
Message-ID: <386716.c2746400253@nixpkgs.nixlore.dev>
In-Reply-To: <386716@nixpkgs.nixlore.dev>
References: <386716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386716#issuecomment-2746400253
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with:
```
error: builder for '/nix/store/dsxy9xqr6gjd2b57zpcsl31iv58lvgrw-turbo-unwrapped-2.4.2.drv' failed with exit code 101;
       last 25 log lines:
       >    Compiling swc_ecma_visit v0.104.8
       >    Compiling async-graphql-axum v7.0.7
       >    Compiling turborepo-ui v0.1.0 (/build/source/crates/turborepo-ui)
       >    Compiling turborepo-vercel-api-mock v0.1.0 (/build/source/crates/turborepo-vercel-api-mock)
       >    Compiling tonic v0.11.0
       >    Compiling zstd v0.12.3+zstd.1.5.2
       >    Compiling turborepo-cache v0.1.0 (/build/source/crates/turborepo-cache)
       >    Compiling turborepo-telemetry v0.1.0 (/build/source/crates/turborepo-telemetry)
       >    Compiling turborepo-auth v0.1.0 (/build/source/crates/turborepo-auth)
       >    Compiling turborepo-env v0.1.0 (/build/source/crates/turborepo-env)
       >    Compiling git2 v0.20.0
       >    Compiling turbo-trace v0.1.0 (/build/source/crates/turbo-trace)
       >    Compiling turborepo-scm v0.1.0 (/build/source/crates/turborepo-scm)
       > error[E0658]: use of unstable library feature 'option_get_or_insert_default'
       >    --> crates/turborepo-lib/src/turbo_json/mod.rs:684:14
       >     |
       > 684 |             .get_or_insert_default();
       >     |              ^^^^^^^^^^^^^^^^^^^^^
       >     |
       >     = note: see issue #82901 <https://github.com/rust-lang/rust/issues/82901> for more information
       >     = help: add `#![feature(option_get_or_insert_default)]` to the crate attributes to enable
       >     = note: this compiler was built on 2024-10-15; consider upgrading it if it is out of date
       >
       > For more information about this error, try `rustc --explain E0658`.
       > error: could not compile `turborepo-lib` (lib) due to 1 previous error
       For full logs, run 'nix log /nix/store/dsxy9xqr6gjd2b57zpcsl31iv58lvgrw-turbo-unwrapped-2.4.2.drv'.
```
