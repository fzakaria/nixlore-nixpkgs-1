From: "galderz" <galderz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: jdk for darwin/aarch64
Date: Thu, 06 Mar 2025 07:00:57 +0000
Message-ID: <387516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387516
X-GitHub-Login: galderz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

I develop functionality on OpenJDK and some of that time I spend it on darwin/aarch64. I saw that a jdk package that achieves this [exists](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/development/compilers/openjdk/generic.nix) but it doesn't cover darwin/aarch64, so I managed to achieve it with a very basic setup.

I'm a nix beginner so I've reached the end of what I'm capable of doing right now. Also, the setup above is enough for my use cases, but maybe someone can take this further and make it a proper package or integrate it into the existing [package](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/development/compilers/openjdk/generic.nix) definition.

My experiment can be found [here](https://github.com/galderz/colata/blob/main/nix-darwin).

Let me know explain in detail what I did:

OpenJDK build engineers have been working on devkits that package up system dependencies to feed them into a build. Devkits can be created for a variety of platforms and indeed you can also create it for mac.

So, the first thing I did is build the mac devkit. To do that, all I needed to do is point to an XCode installation. So, given an [openjdk/jdk checkout](https://github.com/openjdk/jdk), you would invoke:
```bash
$ cd jdk/make/devkit
$ bash ./createMacosxDevkit.sh /Applications/Xcode.app
```
Then I added this manually to the nix store:
```
$ cd jdk/build/devkit
$ nix-store --add-fixed --recursive sha256 Xcode16.2-MacOSX15
/nix/store/vhsix1jn849mpxggwbw2zh1nbxpy0grc-Xcode16.2-MacOSX15
```
Then I was able to create the following `shell.nix` file:
```
{ pkgs ? import <nixpkgs> {} }:

let
  devkit = "/nix/store/vhsix1jn849mpxggwbw2zh1nbxpy0grc-Xcode16.2-MacOSX15";
in
pkgs.mkShell {
  packages = [
    pkgs.autoconf
    pkgs.jdk23
    pkgs.clang

    devkit
  ];

  shellHook = ''
    echo "Setting DEVKIT_ROOT to path of the devkit in the Nix store."
    export DEVKIT_ROOT=${devkit}

    echo "Setting MIGCC to clang compiler cc binary."
    export MIGCC="${pkgs.clang}/bin/cc"
  '' ;
}
```
And when I do `nix-shell` on that, I can first configure the jdk build:
```
[nix-shell: jdk] $ bash configure \
    --with-boot-jdk=$(dirname $(dirname $(readlink -f $(which java)))) \
    --with-devkit=$DEVKIT_ROOT
...
A new configuration has been successfully created in
/Users/galder/1/colata/nix-darwin/jdk/build/macosx-aarch64-server-release
using configure arguments '--with-boot-jdk=/nix/store/wm5rma6x2527qmypzj7rwml8vf9vprgj-zulu-ca-jdk-23.0.0/zulu-23.jdk/Contents/Home --with-devkit=/nix/store/vhsix1jn849mpxggwbw2zh1nbxpy0grc-Xcode16.2-MacOSX15'.

Configuration summary:
* Name:           macosx-aarch64-server-release
* Debug level:    release
* HS debug level: product
* JVM variants:   server
* JVM features:   server: 'cds compiler1 compiler2 dtrace epsilongc g1gc jfr jni-check jvmci jvmti management parallelgc serialgc services shenandoahgc vm-structs zgc'
* OpenJDK target: OS: macosx, CPU architecture: aarch64, address length: 64
* Version string: 25-internal-adhoc.galder.jdk (25-internal)
* Source date:    315532800 (1980-01-01T00:00:00Z)

Tools summary:
* Boot JDK:       openjdk version "23" 2024-09-17 OpenJDK Runtime Environment Zulu23.28+85-CA (build 23+37) OpenJDK 64-Bit Server VM Zulu23.28+85-CA (build 23+37, mixed mode, sharing) (at /nix/store/wm5rma6x2527qmypzj7rwml8vf9vprgj-zulu-ca-jdk-23.0.0/zulu-23.jdk/Contents/Home)
* Toolchain:      clang (clang/LLVM from Xcode 16.2)
* Devkit:         Xcode 16.2 (devkit) (/nix/store/vhsix1jn849mpxggwbw2zh1nbxpy0grc-Xcode16.2-MacOSX15)
* C Compiler:     Version 16.0.0 (at /nix/store/vhsix1jn849mpxggwbw2zh1nbxpy0grc-Xcode16.2-MacOSX15/Xcode/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/clang)
* C++ Compiler:   Version 16.0.0 (at /nix/store/vhsix1jn849mpxggwbw2zh1nbxpy0grc-Xcode16.2-MacOSX15/Xcode/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/clang++)

Build performance summary:
* Build jobs:     14
* Memory limit:   49152 MB
```
Then build the jdk:
```
[nix-shell: jdk] $ make
...
Finished building target 'default (exploded-image)' in configuration 'macosx-aarch64-server-release'
```
And we can verify that it works:
```bash
[nix-shell: jdk] $ ./build/macosx-aarch64-server-release/jdk/bin/java --version
openjdk 25-internal 2025-09-16
OpenJDK Runtime Environment (build 25-internal-adhoc.galder.jdk)
OpenJDK 64-Bit Server VM (build 25-internal-adhoc.galder.jdk, mixed mode)
```
### Upstream homepage

https://openjdk.org

### Source URL

https://github.com/openjdk/jdk

### License

GPL 2.0

### Platforms

aarch64-darwin

### Additional context

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28new%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%220.kind%3A+packaging+request%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### For this package's maintainers:

Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387516
