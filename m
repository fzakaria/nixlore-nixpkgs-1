From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ld: framework not found CoreFoundation when compiling with installed clang or gcc on apple silicon
Date: Sat, 13 Apr 2024 21:21:38 +0000
Message-ID: <306279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306279
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run `cargo install wasm-pack` on my M3 macbook pro, I get this error output:

```
 = note: ld: framework not found CoreFoundation
          collect2: error: ld returned 1 exit status

error: could not compile `wasm-pack` (bin "wasm-pack") due to 1 previous error
```

**Steps To Reproduce**

1. Add packages with home-manager:

```
  home.packages = with pkgs; [
    rustup
    gcc
    # or clang
  ];
```
2. run `cargo install wasm-pack` (see: https://github.com/rustwasm/wasm-pack)

**Expected behavior**

The command should install wasm-pack and other rust binaries correctly.

**`nix-env --version` output**
```
$ nix-env --version
nix-env (Nix) 2.18.1
```

**Additional context**

* Switching the PATH order by putting `/usr/local/bin` first fixes this if gcc/clang are installed by nix.
* Not installing gcc or clang but using the provided ones from installing xcode command line tools prevents this issue from happening.

**Priorities**

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306279
