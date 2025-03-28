From: "galderz" <galderz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: jdk for darwin/aarch64
Date: Fri, 28 Mar 2025 09:16:56 +0000
Message-ID: <387516.c2760642591@nixpkgs.nixlore.dev>
In-Reply-To: <387516@nixpkgs.nixlore.dev>
References: <387516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387516#issuecomment-2760642591
X-GitHub-Login: galderz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made some progress with this which I thought I'd share. My latest `shell.nix` looks like this:
```
{ pkgs ? import <nixpkgs> {} }:

let
  devkit = "/nix/store/vhsix1jn849mpxggwbw2zh1nbxpy0grc-Xcode16.2-MacOSX15";
in
pkgs.mkShell {
  packages = [
    pkgs.ant
    pkgs.autoconf
    pkgs.capstone
    pkgs.temurin-bin-23

    devkit
  ];

  shellHook = ''
    export ANT_HOME="${pkgs.ant}/share/ant"
    echo "Setting ANT_HOME to $ANT_HOME"

    export BOOT_JDK_HOME="${pkgs.temurin-bin-23}"
    echo "Setting BOOT_JDK_HOME to $BOOT_JDK_HOME"

    export CAPSTONE_HOME="${pkgs.capstone}"
    echo "Setting CAPSTONE_HOME to $CAPSTONE_HOME"

    export DEVKIT_ROOT=${devkit}
    echo "Setting DEVKIT_ROOT to $DEVKIT_ROOT"

    export MIGCC="${devkit}/Xcode/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/cc"
    echo "Setting MIGCC to $MIGCC"

    unset SOURCE_DATE_EPOCH
    echo "Unsetting SOURCE_DATE_EPOCH to avoid errors running tests"
  '' ;
}
```
The configure I use is this:
```
bash configure \
  --disable-precompiled-headers \
  --with-boot-jdk=${BOOT_JDK_HOME} \
  --with-devkit=${DEVKIT_ROOT} \
  --enable-hsdis-bundling \
  --with-jmh=build/jmh/jars \
  --with-capstone=$(CAPSTONE_HOME) \
  --with-hsdis=capstone
```
`unset SOURCE_DATE_EPOCH` is important for running JMH microbenchmarks. Without it you get this error:
```
/nix/store/5y040sypyg0amh0igxs9rnx5fmj0d88i-temurin-bin-23.0.2/bin/jar --create --date 1980-01-01T00:00:00Z --file /Users/galder/1/jdk-avoid-cmov-long-min-max/build/release-darwin-arm64/support/modules_libs/java.base/jrt-fs.jar --manifest /Users/galder/1/jdk-avoid-cmov-long-min-max/build/release-darwin-arm64/support/modules_libs/java.base/_the.jrt-fs.jar_manifest 
...
date 1980-01-01T00:00:00Z is not within the valid range 1980-01-01T00:00:02Z to 2099-12-31T23:59:59Z
```
The validation in OpenJDK seems to be coming from https://github.com/openjdk/jdk/pull/6481#issuecomment-984220137 (fished by @andrew-m-leonard)

ANT is used to be able to generate IDEA project files via the `bin/idea.sh` script.
