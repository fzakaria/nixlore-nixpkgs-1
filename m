From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Looking for a better way to setup clangd when cross-compiling
Date: Tue, 01 Oct 2024 13:25:16 +0000
Message-ID: <345704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345704
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When working with cross-compiled c/c++ code (e.g: embedded development, OS development) the wrapped clang toolchain is a huge annoyance because clangd *always* looks for the host libc instead of respecting the one used by the compiler.

Even when correctly feeding it as much information as possible (build-system generated `compile_commands.json`, whitelisted `--query-driver`, etc.) the system headers will still be preferred by clangd because of nixpkgs' wrappers.

The one solution I found for this was to use the `clang-unwrapped` package, which seems (?) to be the only way to get an unwrapped clangd binary. That gets me proper libc detection through clangd's driver detection heuristics but compiler built-in headers (e.g stddef.h) aren't found. To workaround the last issue I add the compiler's built-in include directory to clangd manually. Something like:

```
# .clangd

CompileFlags:
    Add: [-Ipath/to/custom/toolchain/gcc/gcc/include]
```

My question is: is this the best way to do it? I am no expert in the intricacies of nixpkgs' wrappers and these conclusions are more from a lot of experimentation than actual knowledge.

EDIT:

You can slightly improve that last step by passing the compiler's resource directory as `resource-dir`, instead of appending the compiler's resource directory's include directory to the clangd's include list:

```
# .clangd

CompileFlags:
    Add: [-resource-dir=path/to/custom/toolchain/gcc/gcc]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345704
