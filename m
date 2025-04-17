From: "1muen" <1muen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: android-studio-full: Installing android-studio-full with manual allowUnfreePredicate
Date: Thu, 17 Apr 2025 20:21:55 +0000
Message-ID: <399567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399567
X-GitHub-Login: 1muen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

At building a configuration with android-studio-full I get errors like this, that I should allow unfree licenses:
```
[...]
       … while evaluating derivation 'android-sdk-emulator-35.5.8'
         whose name attribute is located at /nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source/pkgs/stdenv/generic/make-derivation.nix:438:13
[...]
       … while calling anonymous lambda
         at /nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:336:31:
          335|       mkdir -p system-images
          336|       ${lib.concatMapStrings (system-image: ''
             |                               ^
          337|         apiVersion=$(basename $(echo ${system-image}/libexec/android-sdk/system-images/*))

       … in the condition of the assert statement
         at /nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source/lib/customisation.nix:422:9:
          421|       outPath =
          422|         assert condition;
             |         ^
          423|         drv.outPath;

       … while evaluating the attribute 'handled'
         at /nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source/pkgs/stdenv/generic/check-meta.nix:620:9:
          619|         # or, alternatively, just output a warning message.
          620|         handled = (
             |         ^
          621|           if valid == "yes" then

       … from call site
         at /nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source/pkgs/stdenv/generic/check-meta.nix:624:14:
          623|           else if valid == "no" then
          624|             (handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; })
             |              ^
          625|           else if valid == "warn" then

       … while calling 'handleEvalIssue'
         at /nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source/pkgs/stdenv/generic/check-meta.nix:287:5:
          286|     { meta, attrs }:
          287|     {
             |     ^
          288|       reason,

       … while calling the 'throw' builtin
         at /nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source/pkgs/stdenv/generic/check-meta.nix:304:5:
          303|     in
          304|     handler msg;
             |     ^
          305|

       error: Package ‘android-sdk-system-image-32-google_apis_playstore-arm64-v8a-system-image-32-google_apis_playstore-x86_64-32-google_apis_playstore-arm64-v8a-32-google_apis_playstore-x86_64’ in /nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source/pkgs/development/mobile/androidenv/default.nix:36 has an unfree license (‘unfree’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "android-sdk-system-image-32-google_apis_playstore-arm64-v8a-system-image-32-google_apis_playstore-x86_64"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
[...]
```
However I dont want to manually list every android-sdk-system-image in allowUnfreePredicate like this:
  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
[...]
      "android-studio-stable"
      "android-sdk-cmdline-tools"
      "android-sdk-platform-tools"
      "android-sdk-tools"
      "android-sdk-emulator"
      "android-sdk-system-image"
      "android-sdk-system-image-32-google_apis-arm64-v8a-system-image-32-google_apis-x86_64"
      "android-sdk-system-image-32-google_apis_playstore-arm64-v8a-system-image-32-google_apis_playstore-x86"
    ];

### Steps to reproduce

  nixpkgs.config.android_sdk.accept_license = true;
  environment.systemPackages = with pkgs; [
    android-studio-full
  ];
}

### Expected behaviour

**Solution Ideas:**
 - considder licenses as okay = ["android-sdk-license"]
 - set allowUnfreePredicate in another way so I only have to include android-sdk-system-image and not every single one of them
 - another option that ignores license errors by package wildcard = ["android-sdk-*"]
 - I use nom to show the changes between two builds:
```
[...]
[A.]  #002  android-sdk-build-tools                                  36.0.0
[A.]  #003  android-sdk-cmake                                        3.31.6
[A.]  #004  android-sdk-emulator                                     35.5.8
[A.]  #005  android-sdk-ndk                                          28.0.13004108
[A.]  #006  android-sdk-platform-tools                               35.0.2
[A.]  #007  android-sdk-platforms                                    32, 33, 34, 35, 36
[A.]  #008  android-sdk-system-image                                 32-google_apis-arm64-v8a-system-image-32-google_apis-x86_64-32-google_apis-arm64-v8a-32-google_apis-x86_64, 32-google_apis_playstore-arm64-v8a-system-image-32-google_apis_playstore-x86_64-32-google_apis_playstore-arm64-v8a-32-google_apis_playstore-x86_64, 33-google_apis-arm64-v8a-system-image-33-google_apis-x86_64-33-google_apis-arm64-v8a-33-google_apis-x86_64, 33-google_apis_playstore-arm64-v8a-system-image-33-google_apis_playstore-x86_64-33-google_apis_playstore-arm64-v8a-33-google_apis_playstore-x86_64, 34-google_apis-arm64-v8a-system-image-34-google_apis-x86_64-34-google_apis-arm64-v8a-34-google_apis-x86_64, 34-google_apis_playstore-arm64-v8a-system-image-34-google_apis_playstore-x86_64-34-google_apis_playstore-arm64-v8a-34-google_apis_playstore-x86_64, 35-google_apis-arm64-v8a-system-image-35-google_apis-x86_64-35-google_apis-arm64-v8a-35-google_apis-x86_64, 35-google_apis_playstore-arm64-v8a-system-image-35-google_apis_playstore-x86_64-35-google_apis_playstore-arm64-v8a-35-google_apis_playstore-x86_64, 36-google_apis-arm64-v8a-system-image-36-google_apis-x86_64-36-google_apis-arm64-v8a-36-google_apis-x86_64, 36-google_apis_playstore-arm64-v8a-system-image-36-google_apis_playstore-x86_64-36-google_apis_playstore-arm64-v8a-36-google_apis_playstore-x86_64
[A+]  #009  android-studio-stable                                    2024.3.1.14, 2024.3.1.14-fhs-env-2024.3.1.14, 2024.3.1.14-fhs-env-2024.3.1.14-bwrap, 2024.3.1.14-fhs-env-2024.3.1.14-fhsenv-profile, 2024.3.1.14-fhs-env-2024.3.1.14-fhsenv-rootfs, 2024.3.1.14-fhs-env-2024.3.1.14-init, 2024.3.1.14-unwrapped
[A.]  #010  android-studio.desktop                                   <none>
[A.]  #011  androidenv-android-sdk-license                           <none>
[A.]  #012  androidsdk                                               <none>
[A.]  #013  androidsdk-tools                                         <none>
[...]
```
Here is android-sdk-system-image listed as a package with 32-google_apis-arm64-v8a-system-image... listed as versions.
android-sdk-platforms is also listed with multiple versions but I didnt needed to allow every single unfree version.

Yes, the easy temporary workaround is allowUnfree = true but I want to be aware of any other unfree packages that get into my system.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.23, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`

### Notify maintainers

@alapshin @JohnRTitor @numinit

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399567
