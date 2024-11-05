From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcbuild: look in native toolchain when `/usr/bin` is in path
Date: Tue, 05 Nov 2024 19:41:54 +0000
Message-ID: <353893.c2458016121@nixpkgs.nixlore.dev>
In-Reply-To: <353893@nixpkgs.nixlore.dev>
References: <353893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353893#issuecomment-2458016121
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing was done by running `nix develop` in for a bootstrap drv with `xcrun` in the path.

```shell
$ nix develop '/nix/store/0p81gq140507y5f4kwgmd81agnn06qqd-llvm-16.0.6.drv^*'
$ xcrun --find clang
/nix/store/i4zh5r1z8h02v9gm056fd7za5a10aqqy-bootstrap-stage-xclang-clang-wrapper-boot/bin/clang
$ xcrun --find swift
/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/swift
$ xcrun --find ibtool
/Applications/Xcode.app/Contents/Developer/usr/bin/ibtool
$ ibtool
Error: No arguments specified, please consult `man ibtool` in Terminal.
```
