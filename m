From: "MROvaiz" <MROvaiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flutter app build error, Cmake PkgConfig::GTK and graphite2 include missing.
Date: Wed, 11 Sep 2024 04:47:50 +0000
Message-ID: <341147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341147
X-GitHub-Login: MROvaiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Error while running `flutter run` in unstable nixpkgs
```console
[mro@nixbin:~/github/mrovaiz/flutter/my_app]$ flutter run
Launching lib/main.dart on Linux in debug mode...
CMake Error in CMakeLists.txt:
  Imported target "PkgConfig::GTK" includes non-existent path

    "/nix/store/bbp2rgd41n030a1wrr1k8ci7p41w82db-graphite2-1.3.14/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.

CMake Generate step failed.  Build files cannot be regenerated correctly.
Building Linux application...                                           
Error: Unable to generate build files
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. add environment pkg `flutter`.
2. new folder `flutter create my_app`.
3. run `flutter run` inside my_app.
4. you will receive above error.

### Expected behavior
App should be build and show the linux app or web. 

### Additional context
`/nix/store/bbp2rgd41n030a1wrr1k8ci7p41w82db-graphite2-1.3.14` folder exist, but no include inside graphite2.
this issue was also raise in forums
[nixos-forum](https://discourse.nixos.org/t/build-error-when-running-flutter-app/51394)
[stackoverflow](https://stackoverflow.com/questions/78934628/build-error-when-running-flutter-app-in-nixos)

### Notify maintainers
@RossComputerGuy 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[mro@nixbin:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.49, NixOS, 24.11 (Vicuna), 24.11.20240906.574d1ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/5w3dp0m37794iffsbm9vd9f1xmmhda6i-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341147
