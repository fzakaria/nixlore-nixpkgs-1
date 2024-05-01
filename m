From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: flutter/dart: add android as `flutterTargetPlatform`
Date: Wed, 01 May 2024 00:06:27 +0000
Message-ID: <307983.c2087746071@nixpkgs.nixlore.dev>
In-Reply-To: <307983@nixpkgs.nixlore.dev>
References: <307983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307983#issuecomment-2087746071
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit





> unfortunately `ncurses`doesnt build in current unstable? :
> 
> ```
> error: builder for '/nix/store/dx4xm24c41a2qi09bf7bssz0mnz8i1nc-ncurses-abi5-compat-6.4.drv' failed to produce output path for output 'dev' at '/nix/store/dx4xm24c41a2qi09bf7bssz0mnz8i1nc-ncurses-abi5-compat-6.4.drv.chroot/nix/store/hhp9krlc6vkw7dyl7wrfrzw0xfcilz1f-ncurses-abi5-compat-6.4-dev'
> error: 1 dependencies of derivation '/nix/store/63qhvi8s50jmcxdmpkpyx3dfz136hzw8-android-sdk-build-tools-34.0.0.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/lswlkmcl4k8a8lh3mlkhq9sbgpgiyx4n-androidsdk.drv' failed to build
> ```

I just built android sdk build tools 34.0.0 on `NixOS/nixpkgs/cf8cc1201be8bc71b7cbbbdaf349b22f4f99c7ae` like this:
```nix
buildToolsVersionForAapt2 = "34.0.0";
androidComposition = pkgs.androidenv.composeAndroidPackages {
  # Installing both version for aapt2 and version that flutter wants
  buildToolsVersions = [buildToolsVersionForAapt2 "30.0.3"];
  platformVersions = ["34" "33" "31" "30"];
  abiVersions = ["armeabi-v7a" "arm64-v8a" "x86" "x86_64"];
  toolsVersion = "26.1.1";
  platformToolsVersion = "33.0.3";
  extraLicenses = [
    "android-googletv-license"
    "android-sdk-arm-dbt-license"
    "android-sdk-license"
    "android-sdk-preview-license"
    "google-gdk-license"
    "intel-android-extra-license"
    "intel-android-sysimage-license"
    "mips-android-sysimage-license"
  ];
};

```
it built fine for me
