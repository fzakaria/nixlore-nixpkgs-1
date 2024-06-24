From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16.libunwind: fix aarch64-android build
Date: Mon, 24 Jun 2024 16:40:59 +0000
Message-ID: <321586.c2186987372@nixpkgs.nixlore.dev>
In-Reply-To: <321586@nixpkgs.nixlore.dev>
References: <321586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321586#issuecomment-2186987372
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Buiding hello works, but it doesn't run on an Android device.
```
$ file ./result/bin/hello
./result/bin/hello: ELF 64-bit LSB pie executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /system/bin/linker64, not stripped

# on Android device
/data/local/tmp $ ./hello
CANNOT LINK EXECUTABLE "./hello": library "libunwind.so.1" not found: needed by main executable
```

Edit: Building `.\#pkgsCross.aarch64-android-prebuilt.hello` works and runs:
```
$ file result/bin/hello 
result/bin/hello: ELF 64-bit LSB pie executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /system/bin/linker64, not stripped

# on Android device
/data/local/tmp $ ./hello
Hello, world!
```
