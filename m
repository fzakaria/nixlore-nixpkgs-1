From: "noelemahcz" <noelemahcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd wrapper script breaks clangd for ARM by adding unwanted x86_64 include paths
Date: Thu, 18 Sep 2025 18:17:31 +0000
Message-ID: <348791.c3308950846@nixpkgs.nixlore.dev>
In-Reply-To: <348791@nixpkgs.nixlore.dev>
References: <348791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348791#issuecomment-3308950846
X-GitHub-Login: noelemahcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried `pkgsCross.arm-embedded.buildPackages.clang-tools`

Hi @NickCao and everyone,

I've been following this thread and a similar issue with a `mingw-w64` cross-compilation setup (`x86_64-linux` -> `x86_64-w64-mingw32`). After a deep dive, I can confirm that your suggestion points to a potentially viable solution, and I want to share the detailed reasoning which also explains the root cause of the original problem.

**A Potentially Working Solution: `buildPackages`**

Using `pkgsCross.<target>.buildPackages.clang-tools` (in my case, `pkgs.pkgsCross.ucrt64.buildPackages.clang-tools`) appears to work correctly for this specific target, seemingly without needing `--query-driver` or other flags. The original reporter's build failure was likely an unrelated issue, as the logic behind this solution is sound.

**The Root Cause: Incorrect Dependency in the `clang-tools` Wrapper**

The core issue lies in how the standard `pkgs.clang-tools` is packaged. Its wrapper script's behavior leads to environment pollution in cross-compilation scenarios.

1.  **The Wrapper's Logic**: The `clangd` wrapper script unconditionally exports `CPATH` and `CPLUS_INCLUDE_PATH`. It populates these variables by reading `nix-support` files from its `@clang@` dependency.

2.  **The Wrong Dependency**: When using `pkgs.clang-tools`, the `@clang@` dependency resolves to the **native** `clang-wrapper` (`pkgs.clang`). This native wrapper's `nix-support` directory correctly points to the build platform's native libraries (e.g., `glibc`).

3.  **The Environment Pollution**: Consequently, the wrapper script injects the build machine's native include paths (`glibc`) into the environment. When `clangd` uses `--query-driver` to execute a cross-compiler (e.g., `mingw-g++`), the cross-compiler inherits this polluted environment. Its own wrapper script then reads the polluted `CPATH` and adds the native `glibc` paths to its own include list, causing the header conflicts or "not found" observed by many.

**Why `buildPackages` Appears to Work**

Your suggestion seems to work by leveraging Nix's cross-compilation stages:

-   `ucrt.buildPackages.clang-tools` provides a native `clang-tools` package, but crucially, its `@clang@` dependency is resolved to a **cross-compiling** `clang-wrapper` (`ucrt.buildPackages.clang`).
-   This cross-aware wrapper has `nix-support` files pointing to the correct **cross-compilation libraries (MinGW)**, not `glibc`.
-   As a result, the `clangd` wrapper script injects the correct MinGW paths, providing a clean environment.

**A Related Packaging Issue: `.override { stdenv = ...; }` is Ineffective**

I also want to highlight a related, non-intuitive behavior this investigation revealed. One might expect that `pkgs.clang-tools.override { stdenv = pkgs.pkgsCross.ucrt64.buildPackages.stdenv; }` would also work. However, it does not.

This is because the `clang-tools` derivation's behavior is almost entirely determined by its `clang` **argument**, not its own `stdenv`. The `.override` only changes the `stdenv` of the `clang-tools` derivation itself, but it fails to change the `clang` argument, which remains the native `pkgs.clang`.

The PR (`#354755`) that makes the wrapper script check for `--query-driver` is a different approach. It aims to fix `pkgs.clang-tools` itself, allowing it to be used in cross-compilation, though it would still require the use of the `--query-driver` argument. The `buildPackages` method, on the other hand, provides an environment that works without this specific argument, at least for the `ucrt64` target (the one I have personally tested).

Thank you for suggesting to this alternative solution. I hope this detailed explanation helps clarify the underlying mechanics for others.
