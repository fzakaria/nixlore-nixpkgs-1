From: "Anninzy" <Anninzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luau-lsp: init at 1.45.0
Date: Fri, 02 May 2025 06:26:51 +0000
Message-ID: <395892.c2846466755@nixpkgs.nixlore.dev>
In-Reply-To: <395892@nixpkgs.nixlore.dev>
References: <395892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395892#issuecomment-2846466755
X-GitHub-Login: Anninzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[100%] Linking CXX executable luau-lsp
ld: warning: ignoring file /nix/store/b1a3d7b0kvr03q7mgy6may69m1c3k76a-libcxx-19.1.7/lib/libc++.dylib, building for macOS-x86_64 but attempting to link with file built for macOS-arm64
ld: warning: ignoring file /nix/store/xpja3ad45p55aryvgng6g9grp8yivvsd-clang-wrapper-19.1.7/resource-root/lib/darwin/libclang_rt.osx.a, building for macOS-x86_64 but attempting to link with file built for Mac Catalyst-arm64
Undefined symbols for architecture x86_64:
...
```
This appears to be the issue, but I don't really know how to fix it

According to the [build log](https://github.com/JohnnyMorganz/luau-lsp/actions/runs/14649173324/job/41110609879#step:13:158) on the luau-lsp repo, it seems that it is built with `AppleClang 15.0.0.15000309`, this failed build uses `Clang 19.1.7`, but I'm not sure if that is the problem, nor how to test it without a Mac
