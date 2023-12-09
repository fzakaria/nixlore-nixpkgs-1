From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dioxus-cli: 0.4.1 -> 0.4.3
Date: Sat, 09 Dec 2023 22:52:31 +0000
Message-ID: <273172.c1848772065@nixpkgs.nixlore.dev>
In-Reply-To: <273172@nixpkgs.nixlore.dev>
References: <273172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273172#issuecomment-1848772065
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [README examples](https://github.com/DioxusLabs/dioxus/blob/v0.4.3/packages/cli/README.md?plain=1) are being interpreted as Rust tests by `rustdoc`, since they don't specifiy a language. (e.g. ```sh).

> Please note that by default, if no language is set for the block code, rustdoc assumes it is Rust code. 

```
---- src/lib.rs - (line 32) stdout ----
 error: expected one of `!`, `.`, `::`, `;`, `?`, `{`, `}`, or an operator, found `install`
  --> src/lib.rs:33:7
   |
 3 | cargo install --path . --debug
   |       ^^^^^^^ expected one of 8 possible tokens
```

We could just disable `doctests` for now.

```nix
# run all tests except doctests
cargoTestFlags = [
  "--lib"
  "--bins"
  "--tests"
];
```
