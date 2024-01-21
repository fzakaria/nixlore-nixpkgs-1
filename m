From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: anbox
Date: Sun, 21 Jan 2024 14:26:06 +0000
Message-ID: <282601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282601
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. nix build .#anbox

Requires a workaround for `cstdint` problem:

> env.CXXFLAGS = toString [ "-include cstdint" ];

> env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=redundant-move" ];

Now it builds!

### Build log
```
/build/source/external/sdbus-cpp/include/sdbus-c++/ConvenienceApiClasses.inl: In destructor 'sdbus::MethodRegistrator::~MethodRegistrator()':
/build/source/external/sdbus-cpp/include/sdbus-c++/ConvenienceApiClasses.inl:74:42: error: redundant move in initialization [-Werror=redundant-move]
   74 |                               , std::move(methodName_)
      |                                 ~~~~~~~~~^~~~~~~~~~~~~
/build/source/external/sdbus-cpp/include/sdbus-c++/ConvenienceApiClasses.inl:74:42: note: remove 'std::move' call
```
Log file: [anbox.txt](https://github.com/NixOS/nixpkgs/files/14001614/anbox.txt)

### Additional context

Clang build fails with:

> error: no matching constructor for initialization of 'std::unique_lock<std::mutex>'

### Notify maintainers

@edwtjo

### Metadata
```console
- system: `"x86_64-linux"`
- host os: `Linux 6.1.72, NixOS, 24.05 (Uakari), 24.05.20240115.c3e128f`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.18.1`
```
---

# PR marking broken

* https://github.com/NixOS/nixpkgs/pull/282603

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282601
