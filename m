From: "PgBiel" <PgBiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: typst-lsp
Date: Tue, 12 Dec 2023 22:10:58 +0000
Message-ID: <273835.c1852893829@nixpkgs.nixlore.dev>
In-Reply-To: <273835@nixpkgs.nixlore.dev>
References: <273835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273835#issuecomment-1852893829
X-GitHub-Login: PgBiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My two cents: The `workspace.lints` feature [was added to Cargo in Rust 1.74.0](https://blog.rust-lang.org/2023/11/16/Rust-1.74.0.html#lint-configuration-through-cargo) (which `typst`, a dependency of `typst-lsp`, seems to require), so the following lines of the error suggest it's not being built with Rust 1.74.0:

```
       > Caused by:
       >   failed to parse manifest at `/build/cargo-vendor-dir/typst-0.10.0/Cargo.toml`
       >
       > Caused by:
       >   error inheriting `lints` from workspace root manifest's `workspace.lints`
```
