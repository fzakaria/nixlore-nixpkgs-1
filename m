From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages: llvmPackages_19 -> llvmPackages_21
Date: Fri, 19 Sep 2025 05:30:22 +0000
Message-ID: <407738.c3310653984@nixpkgs.nixlore.dev>
In-Reply-To: <407738@nixpkgs.nixlore.dev>
References: <407738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407738#issuecomment-3310653984
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that cabe58b6d6921a523307426616f6cd5c94d65079 `llvmPackages: llvmPackages_19 -> llvmPackages_21` broke a few packages in `staging`:

- `nixd`:

  ```
  $ nix build --no-link -f. nixd -L
  ...
  nixd> llvm-config found: NO
  nixd> Run-time dependency LLVM found: NO (tried config-tool)
  nixd>
  nixd> meson.build:34:7: ERROR: Dependency lookup for llvm with method 'cmake' failed: Dependency LLVM not found:     PACKAGE_FOUND is false
  ```
- `cvise`:

  ```
  $ nix build --no-link -f. cvise -L
  ...
  cvise> [ 44%] Building CXX object clang_delta/CMakeFiles/clang_delta.dir/MergeBaseClass.cpp.o
  cvise> In file included from /build/source/clang_delta/RemoveBaseClass.cpp:19:
  cvise> /build/source/clang_delta/CommonRenameClassRewriteVisitor.h: In member function ‘bool   clang_delta_common_visitor::CommonRenameClassRewriteVisitor<T>::VisitDependentTemplateSpe cializationTypeLoc(clang::DependentTemplateSpecializationTypeLoc)’:
  cvise> /build/source/clang_delta/CommonRenameClassRewriteVisitor.h:371:40: error: ‘const class clang::DependentTemplateSpecializationType’ has no member named ‘getIdentifier’
  cvise>   371 |   const IdentifierInfo *IdInfo = DTST->getIdentifier();
  cvise>       |                                        ^~~~~~~~~~~~~
  ```
