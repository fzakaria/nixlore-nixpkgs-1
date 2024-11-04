From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: only use LTO with GCC
Date: Mon, 04 Nov 2024 08:07:32 +0000
Message-ID: <353576.rc1827323184@nixpkgs.nixlore.dev>
In-Reply-To: <353576.rc1827189312@nixpkgs.nixlore.dev>
References: <353576@nixpkgs.nixlore.dev> <353576.rc1827189312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353576#discussion_r1827323184
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
> @@ -190,7 +190,7 @@ stdenv.mkDerivation {
>      [
>        # Enable LTO, since it improves eval performance a fair amount
>        # LTO is disabled on static due to strange linking errors
> -      (lib.mesonBool "b_lto" (!stdenv.hostPlatform.isStatic))
> +      (lib.mesonBool "b_lto" (!stdenv.hostPlatform.isStatic && stdenv.cc.isGNU))

Now that is a problem.
```
nix build --impure --expr '(builtins.getFlake "github:nixos/nixpkgs/master").legacyPackages."${builtins.currentSystem}".lix.override {stdenv = (builtins.getFlake "github:nixos/nixpkgs/master").legacyPackages."${builtins.currentSystem}".llvmPackages.libcxxStdenv;}'
```

```log
[135/486] clang++ -Isrc/libstore/liblixstore.so.p -Isrc/libstore -I../src/libstore -Isrc/libutil -I../src/libutil -flto -fdiagnos>
FAILED: src/libstore/liblixstore.so.p/platform_linux.cc.o 
clang++ -Isrc/libstore/liblixstore.so.p -Isrc/libstore -I../src/libstore -Isrc/libutil -I../src/libutil -flto -fdiagnostics-color>
../src/libstore/platform/linux.cc:743:17: error: use of undeclared identifier 'SYS_seccomp'
  743 |     if (syscall(SYS_seccomp, SECCOMP_SET_MODE_FILTER, 0, &fprog) != 0)
      |                 ^
1 error generated.
```
