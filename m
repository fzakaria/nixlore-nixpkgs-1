From: "lamarios" <lamarios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidenv: composeAndroidPackages "The version xx is missing in paclage addons"
Date: Thu, 10 Apr 2025 07:58:24 +0000
Message-ID: <397610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397610
X-GitHub-Login: lamarios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Trying to compose android sdk packages throws an error with missing packages add ons.

### Steps to reproduce

I have this config to define an android SDK:

```
androidComposition = pkgs.androidenv.composeAndroidPackages {
    #toolsVersion = "26.1.1";
    #platformToolsVersion = "35.0.1";
    buildToolsVersions = [
      "30.0.3"
      "33.0.1"
      "34.0.0"
      "35.0.0"
    ];
    platformVersions = [
      "31"
      "33"
      "34"
      "35"
    ];
    abiVersions = [ "x86_64" "x86" ];
    includeEmulator = true;
   # emulatorVersion = "35.1.4";
    includeSystemImages = true;
    systemImageTypes = [ "google_apis_playstore" "android-tv" "google_apis"];
    includeSources = false;
    includeNDK = true;
    cmakeVersions = [ "3.22.1" ];
    ndkVersions = [
    "26.3.11579264"
  ];
  useGoogleAPIs = true;
  useGoogleTVAddOns = true;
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

And i get the following error:

```
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
error:
       … while calling the 'head' builtin
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while evaluating the attribute 'value'
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/lib/modules.nix:1083:7:
         1082|     // {
         1083|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1084|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc.dbus-1.source':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The version 31 is missing in package addons.
       The only available versions are 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 22, 23, 24, 25, 3, 4, 5, 6, 7, 8, 9.

```

I also tried to run it by commenting all the manual versions and images to have the defaults but i still got the error with different platform version:

```
       error: The version 36 is missing in package addons.
```

### Expected behaviour

The SDK packages are built

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.20250318.b6eaf97`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/vxji3rfnchgl7c7iihisnfpf3kdx9vvi-source`


### Notify maintainers

@numinit @hadilq 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/397610
