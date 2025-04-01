From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polars: 1.21.0 -> 1.26.0
Date: Tue, 01 Apr 2025 16:36:53 +0000
Message-ID: <395077.c2769946694@nixpkgs.nixlore.dev>
In-Reply-To: <395077@nixpkgs.nixlore.dev>
References: <395077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395077#issuecomment-2769946694
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `polars` fails to build:
> 
> ```
> error[E0635]: unknown feature `select_unpredictable`
>  --> crates/polars-utils/src/lib.rs:6:42
>   |
> 6 | #![cfg_attr(feature = "nightly", feature(select_unpredictable))] // For branchless programming.
>   |                                          ^^^^^^^^^^^^^^^^^^^^
> 
> error[E0599]: no method named `select_unpredictable` found for type `bool` in the current scope
>  --> crates/polars-utils/src/select.rs:3:10
>   |
> 3 |     cond.select_unpredictable(true_val, false_val)
>   |          ^^^^^^^^^^^^^^^^^^^^ method not found in `bool`
> 
>    Compiling unicode-normalization v0.1.24
> Some errors have detailed explanations: E0599, E0635.
> For more information about an error, try `rustc --explain E0599`.
> error: could not compile `polars-utils` (lib) due to 2 previous errors
> ```
> 
> Maybe you need to add `RUSTC_BOOTSTRAP = true;`.

done
