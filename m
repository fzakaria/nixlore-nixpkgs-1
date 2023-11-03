From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustCrate: library dependencies are not propagated
Date: Fri, 03 Nov 2023 14:34:55 +0000
Message-ID: <265241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265241
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm building a package using `crate2nix` and somewhere in the dependency tree is the `security-framework-sys` package. Linking the final binary fails because the `Security` framework dependency is not propagated, even though it's in the overrides: https://github.com/NixOS/nixpkgs/blob/6e10eb51fdaf373110d5bee5b7ef598880e52cf0/pkgs/build-support/rust/default-crate-overrides.nix#L249-L251

Perhaps this is as easy as adding the dependencies to the [buildInputs](https://github.com/NixOS/nixpkgs/blob/6e10eb51fdaf373110d5bee5b7ef598880e52cf0/pkgs/build-support/rust/build-rust-crate/default.nix#L282-L283) in `buildRustCrate` so the propagation mechanism works.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265241
