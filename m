From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dart's ffigen is hard to use
Date: Fri, 26 Jul 2024 00:29:00 +0000
Message-ID: <330040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330040
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[ffigen](https://pub.dev/packages/ffigen) uses libclang under the hood, and does not make use of the clang wrapper or any environmental properties. This makes it hard to use, as it cannot find any system headers or the headers of any dependencies.

At the moment, the easiest way to use ffigen is to generate a configuration with Nix like the following:

```nix
writers.writeYAML "ffigen.yaml" {
  llvm-path = [ "${lib.getLib libclang}/lib/libclang.so" ];
  compiler-opts = [
      # C standard implementations
      "-isystem ${lib.getLib libclang}/lib/clang/${lib.versions.major (lib.getVersion libclang)}/include"
      "-idirafter ${stdenv.cc.libc_dev}/include"

      # Any dependencies of the entrypoint headers (as their propagatedBuildInputs are not used)
      # ...
    ];
  headers.entry-points = [ "${myPackage}/include/myPackage/header.h" ];
}
```

Ideally, all of this information should be taken from the environment. ffigen may need to be patched to achieve this.

@NixOS/flutter

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330040
