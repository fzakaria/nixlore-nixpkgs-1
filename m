From: "mcmah309" <mcmah309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Android avdmanager Using Wrong Java Version
Date: Sun, 03 Nov 2024 17:36:52 +0000
Message-ID: <353444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353444
X-GitHub-Login: mcmah309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
avdmanager seem to be using java 11 rather than java 17.
```console
henry@nixos:~/my_system_config (master)$ avdmanager
Error: LinkageError occurred while loading main class com.android.sdklib.tool.AvdManagerCli
        java.lang.UnsupportedClassVersionError: com/android/sdklib/tool/AvdManagerCli has been compiled by a more recent version of the Java Runtime (class file version 61.0), this version of the Java Runtime only recognizes class file versions up to 55.0
henry@nixos:~/my_system_config (master)$ whereis java
java: /nix/store/hzci24n481nnnm365g3gjy1wp1fqi25a-home-manager-path/bin/java
henry@nixos:~/my_system_config (master)$ java --version
openjdk 21.0.3 2024-04-16
OpenJDK Runtime Environment (build 21.0.3+9-nixos)
OpenJDK 64-Bit Server VM (build 21.0.3+9-nixos, mixed mode, sharing)
```

### Steps To Reproduce
Steps to reproduce the behavior:

Add
```nix
pkgs.androidenv.androidPkgs.androidsdk
```
(defined here https://github.com/NixOS/nixpkgs/blob/ca6305bdf65dbc34baf9ad88cbb73f203042a4a9/pkgs/development/mobile/androidenv/default.nix#L18 )

from unstable to your system. Alternatively, since this package is a little heavy, you could use `composeAndroidPackages` instead.
```nix
let
androidComposition = pkgs.androidenv.composeAndroidPackages {
    platformVersions = [ "33" ];
    includeEmulator = true;
    includeSystemImages = true;
  };
in
{
  home.packages = [
      androidComposition.androidsdk
  ];
}
```

### Expected behavior
The cli tool should work.

### Additional context
From the manual: https://nixos.org/manual/nixpkgs/unstable/#android

### Notify maintainers

@numinit @hadilq 

### Metadata

```console
- system: `"x86_64-linux"`
 - host os: `Linux 6.11.0, NixOS, 24.05 (Uakari), 24.05.20240916.086b448`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.5`
 - channels(henry): `"nixos-23.05"`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/home/henry/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353444
