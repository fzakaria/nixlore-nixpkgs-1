From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylyzer: 0.0.67 -> 0.0.68
Date: Sun, 20 Oct 2024 13:41:28 +0000
Message-ID: <349970.c2424967592@nixpkgs.nixlore.dev>
In-Reply-To: <349970@nixpkgs.nixlore.dev>
References: <349970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349970#issuecomment-2424967592
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compilation fails:
```
error[E0005]: refutable pattern in local binding
   --> crates/py2erg/convert.rs:450:13
    |
450 |         let Ok(py_program) = locator.fold(py_program);
    |             ^^^^^^^^^^^^^^ pattern `Err(_)` not covered
    |
    = note: `let` bindings require an "irrefutable pattern", like a `struct` or an `enum` with only one variant
    = note: for more information, visit https://doc.rust-lang.org/book/ch18-02-refutability.html
    = note: the matched value is of type `Result<ModModule<SourceRange>, Infallible>`
help: you might want to use `let else` to handle the variant that isn't matched
    |
450 |         let Ok(py_program) = locator.fold(py_program) else { todo!() };
    |                                                       ++++++++++++++++

For more information about this error, try `rustc --explain E0005`.
error: could not compile `py2erg` (lib) due to 1 previous error
```
Maybe it needs rust 1.82.
