From: "mukilan" <mukilan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidenv: fix NDK toolchains
Date: Sun, 31 Mar 2024 18:00:15 +0000
Message-ID: <300386.rc1545756185@nixpkgs.nixlore.dev>
In-Reply-To: <300386.patch.521ab4f5449a@nixpkgs.nixlore.dev>
References: <300386@nixpkgs.nixlore.dev> <300386.patch.521ab4f5449a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300386#discussion_r1545756185
X-GitHub-Login: mukilan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
> @@ -58,6 +59,14 @@ deployAndroidPackage rec {
> [...]
>        wrapProgram "$(pwd)/$progname" --prefix PATH : "${runtime_paths}"
>      done
> +    # wrab executables in toolchains
> +    find $out/libexec/android-sdk/ndk/${package.revision}/toolchains -type d -name bin | while read bindir; do
> +      find $bindir -maxdepth 1 -type f -executable | while read progname; do
> +        wrapProgram "$progname"\
> +          --prefix PATH : "${runtime_paths}"\
> +          --prefix LD_LIBRARY_PATH : ${lib_paths}

I tried something similar to this approach when I was looking into #298285, but that broke `aapt` because `libc++.so` fom nixpkgs is a linker script:
```shell
[nix-shell:~/dev/sandbox]$ cat shell.nix 
with (import <nixpkgs> ) {
  config = {
    android_sdk.accept_license = true;
    allowUnfree = true;
  };
};
let
  androidComposition = androidenv.composeAndroidPackages {
    platformVersions = [ "34" ];
    includeNDK = true;
    ndkVersion = "26.1.10909125";
    abiVersions = [ "x86_64" ];
  };
  androidSdk = androidComposition.androidsdk;
in
stdenv.mkDerivation rec {
  name = "test-env";

  buildInputs = [
    androidSdk
  ];

  ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
  ANDROID_NDK_ROOT = "${ANDROID_SDK_ROOT}/ndk-bundle";
  LD_LIBRARY_PATH = lib.makeLibraryPath ([ libcxx ]);
}
```
```shell
[nix-shell:~/dev/sandbox]$ $ANDROID_SDK_ROOT/build-tools/34.0.0/aapt
/nix/store/52h1027gg0mbwyaba79rgzl98hb7jxyv-androidsdk/libexec/android-sdk/build-tools/34.0.0/aapt: error while loading shared libraries: /nix/store/zihlra5wv0jahps2dq0w4krbwy32zy04-libcxx-16.0.6/lib/libc++.so: file too short
```
```shell
[nix-shell:~/dev/sandbox/]$ cat /nix/store/zihlra5wv0jahps2dq0w4krbwy32zy04-libcxx-16.0.6/lib/libc++.so
INPUT(libc++.so.1 -lc++abi)
```
Disclaimer: I'm not sure if this is entirely equivalent to the change in the PR and I haven't had a chance to test this patch.
