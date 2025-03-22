From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport 24.11] teleport_15: 15.4.26 -> 15.4.29; teleport_16: 16.4.14 -> 16.4.16; teleport_17: 17.2.1 -> 17.2.9
Date: Sat, 22 Mar 2025 19:28:09 +0000
Message-ID: <387339.c2745420435@nixpkgs.nixlore.dev>
In-Reply-To: <387339@nixpkgs.nixlore.dev>
References: <387339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387339#issuecomment-2745420435
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine on master.

```
johnrtitor@darwin01 ~ % nix build "github:nixos/nixpkgs/master#teleport_17" --print-out-paths --system "x86_64-darwin"
/nix/store/xqyz3080lfwh2h72np5vm375v8j251bs-teleport-17.3.3
johnrtitor@darwin01 ~ % nix build "github:nixos/nixpkgs/master#teleport_16" --print-out-paths --system "x86_64-darwin"
/nix/store/dkxsfi9ic77cgg2n2h934b0ygrbylz1b-teleport-16.4.17
johnrtitor@darwin01 ~ % nix build "github:nixos/nixpkgs/master#teleport_15" --print-out-paths --system "x86_64-darwin"
/nix/store/c90ggy2bjcsr7sgaf9b8z5m3c30a0jbr-teleport-15.4.30
```

But doesn't on `release-24.11` (without this PR patch):

```
johnrtitor@darwin01 ~ % nix build "github:nixos/nixpkgs/release-24.11#teleport_16" --print-out-paths --system "x86_64-darwin"
error: builder for '/nix/store/1yvxa9nin09qdifxkfg19ycb8swda0bf-teleport-rdpclient-16.4.14.drv' failed with exit code 101;
       last 25 log lines:
       >   exit status: 0
       >   exit status: 0
       >   exit status: 0
       >   exit status: 0
       >   exit status: 0
       >   exit status: 0
       >   exit status: 0
       >   exit status: 0
       >   exit status: 0
       >   exit status: 0
       >   exit status: 0
       >   exit status: 0
       >   exit status: 0
       >   exit status: 0
       >   exit status: 0
       >   exit status: 0
       >   exit status: 0
       >   exit status: 0
       >
       >   --- stderr
       >
       >
       >   error occurred: Command env -u IPHONEOS_DEPLOYMENT_TARGET "/nix/store/ff6gfmiq4kx1ic6y40sv7gxcslj28r12-clang-wrapper-16.0.6/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-gdwarf-2" "-fno-omit-frame-pointer" "-m64" "--target=x86_64-apple-darwin" "-mmacosx-version-min=10.12" "-static" "-std=c11" "-I" "/private/tmp/nix-build-teleport-rdpclient-16.4.14.drv-0/teleport-rdpclient-16.4.14-vendor/aws-lc-sys-0.21.2/include" "-I" "/private/tmp/nix-build-teleport-rdpclient-16.4.14.drv-0/teleport-rdpclient-16.4.14-vendor/aws-lc-sys-0.21.2/generated-include" "-I" "/private/tmp/nix-build-teleport-rdpclient-16.4.14.drv-0/teleport-rdpclient-16.4.14-vendor/aws-lc-sys-0.21.2/aws-lc/include" "-I" "/private/tmp/nix-build-teleport-rdpclient-16.4.14.drv-0/teleport-rdpclient-16.4.14-vendor/aws-lc-sys-0.21.2/aws-lc/third_party/s2n-bignum/include" "-Wall" "-Wextra" "-Wno-unused-parameter" "-ffile-prefix-map=/private/tmp/nix-build-teleport-rdpclient-16.4.14.drv-0/teleport-rdpclient-16.4.14-vendor/aws-lc-sys-0.21.2=" "-DBORINGSSL_IMPLEMENTATION=1" "-DBORINGSSL_PREFIX=aws_lc_0_21_2" "-o" "/private/tmp/nix-build-teleport-rdpclient-16.4.14.drv-0/source/target/x86_64-apple-darwin/release/build/aws-lc-sys-c00b8e2939c3a1cf/out/5b139495b82cbe51-bcm.o" "-c" "/private/tmp/nix-build-teleport-rdpclient-16.4.14.drv-0/teleport-rdpclient-16.4.14-vendor/aws-lc-sys-0.21.2/aws-lc/crypto/fipsmodule/bcm.c" with args cc did not execute successfully (status code exit status: 1).
       >
       >
       For full logs, run 'nix log /nix/store/1yvxa9nin09qdifxkfg19ycb8swda0bf-teleport-rdpclient-16.4.14.drv'.
error: 1 dependencies of derivation '/nix/store/lkx4qkbcmzwsakwll91c85b5bjkqlfm0-teleport-16.4.14.drv' failed to build
```

So yeah, I would recommend just marking them as broken so Hydra doesn't try build over and over.
