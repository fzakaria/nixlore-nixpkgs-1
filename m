From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvmPackages should be more easily overridable
Date: Tue, 21 Jan 2025 05:12:08 +0000
Message-ID: <375431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375431
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvmPackages doesn't support overrideScope so it's a pain to override its parts. If you override libllvm you need to manually override everything else that references it including patches. It's easy to accidentally allow a non-overridden copy of libllvm to sneak in.

Example of not-fun overriding lots of separate packages in https://github.com/NixOS/nixpkgs/blob/0f5740f6d9c3d0feb3da06e1da2383204fd6f92e/pkgs/development/rocm-modules/6/llvm/default.nix

There seems to be some support for overriding with .override but it's not clear how to use it. You can't use

```
llvmPackages.overrideScope (final: prev: {
libllvm = prev.libllvm.overrideAttrs { ... };
})
```

https://github.com/NixOS/nixpkgs/blob/0f5740f6d9c3d0feb3da06e1da2383204fd6f92e/pkgs/development/compilers/llvm/common/default.nix#L30-L34

cc @dtzWill  @Ericson2314 @lovek323 @alyssais @RossComputerGuy @rrbutani @sternenseemann

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375431
