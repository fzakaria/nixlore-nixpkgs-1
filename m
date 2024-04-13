From: "ninegua" <ninegua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Impossible to use clang to build rust packages
Date: Sat, 13 Apr 2024 07:52:06 +0000
Message-ID: <303796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303796
X-GitHub-Login: ninegua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we just say that use `setEnv` to force set environment variables before the cargo command is a bad idea?

https://github.com/NixOS/nixpkgs/blob/ac6c93e57592408c7fb65cfd35b3293435589089/pkgs/build-support/rust/lib/default.nix#L57

https://github.com/NixOS/nixpkgs/blob/ac6c93e57592408c7fb65cfd35b3293435589089/pkgs/build-support/rust/hooks/cargo-build-hook.sh#L33

It forces `HOST_CC` to be set to `gcc` even when `stdenv` is switched to llvm, for example the code below would still run `gcc` when building native packages because of the `HOST_CC` setting, which would lead to linking failures:

```
makeRustPlatform {
        rustc = self.rust-stable;
        cargo = self.rust-stable;
        stdenv = self.llvmPackages.libcxxStdenv;
}
```

Note that this problem does not exist with Nixpkgs 23.05. It only becomes a problem after the `setEnv` approach is adopted in 23.11 and newer.

In general, we want environment variables to be configurable. But this `setEnv` thing is just very difficult to override. Would appreciate suggestions on how to override `HOST_CC`, or getting rid of `setEnv` completely. Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303796
