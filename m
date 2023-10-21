From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch flutter 3.13.4
Date: Sat, 21 Oct 2023 20:07:44 +0000
Message-ID: <262188.c1773910937@nixpkgs.nixlore.dev>
In-Reply-To: <262188@nixpkgs.nixlore.dev>
References: <262188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262188#issuecomment-1773910937
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I understand why the Dart extension can't find the dart sdk in PATH.

Let's say I install Flutter and Dart system wide through NixOS.
That means I will have `flutter` and `dart` available in some directory of PATH.

The 2 executables are added to `/run/current-system/sw/bin` (which is in PATH)
```
`/nix/store/<hash>-system-path/`
|
|-bin
  |-flutter (symlink to `/nix/store/<hash>-system-path/bin/flutter` which is a symlink to `/nix/store/<hash>-flutter-wrapped-sdk-links/bin/flutter`)
  |-dart    (symlink to `/nix/store/<hash>-system-path/bin/dart` which is a symlink to `/nix/store/<hash>-flutter-wrapped-sdk-links/bin/dart`)
```
The 2 files are symlinks to files in `/nix/store/<hash>-flutter-wrapped-sdk-links/` which is the wrapped derivation of Flutter
```
`/nix/store/<hash>-flutter-wrapped-sdk-links/`
|
|-bin
  |- flutter (symlink to `/nix/store/<hash>-flutter-wrapped-3.13.4/bin/flutter`)
  |- dart    (symlink to `/nix/store/<hash>-flutter-3.13.4-unwrapped/bin/dart`)
```
That flutter file is also a symlink to this bash file.
```
`/nix/store/<hash>-flutter-wrapped-3.13.4/bin/flutter/`
|
|-bin
  |- flutter (this is wrapper bash file, not a symlink. And it's the only file in this derivation)
```
**So to conclude:**

The symlinks for Flutter will be:
`/run/current-system/sw/bin/flutter` -> `/nix/store/<hash>-system-path/bin/flutter` -> `/nix/store/<hash>-flutter-wrapped-sdk-links/bin/flutter` -> `/nix/store/<hash>-flutter-wrapped-3.13.4/bin/flutter`(bash file).

And the symlinks for Dart:
`/run/current-system/sw/bin/dart` -> `/nix/store/<hash>-system-path/bin/dart` -> `/nix/store/<hash>-flutter-wrapped-sdk-links/bin/dart` -> `/nix/store/<hash>-flutter-3.13.4-unwrapped/bin/dart`(bash file).

**The issue:**

Now ideally, Dart-Code will find the `/nix/store/<hash>-flutter-wrapped-sdk-links/` directory as the Flutter SDK. But instead it resolves `/run/current-system/sw/bin/flutter` with `realpath` straight to `/nix/store/<hash>-flutter-wrapped-3.13.4/bin/flutter`. Skipping the `/nix/store/<hash>-flutter-wrapped-sdk-links/` directory.

Because it failed to find the correct Flutter SDK directory, it now can't find `<sdk>/bin/cache/dart-sdk`.

**Possible solution:**

In my opinion, the best solution is to modify the Nix derivation `/nix/store/<hash>-flutter-wrapped-sdk-links/`, instead of symlinking `bin/flutter` and `bin/dart`, make them a bash file that will serve the same purpose as a symlink.
This way `realpath` will stop at the correct SDK directory.

I think this is the best solution because I've also encountered a similar issue in `flutter-tools.nvim`. Where I had to [patch it](https://github.com/FlafyDev/nixos-config/blob/672ee99848c760bff520d04f865618c8f1af30b6/modules/programs/neovim/flutter-tools-no-resolve.patch) to not resolve the flutter and dart paths. I think this solution will also resolve the need for patching the plugin.

Hopefully I explained it clearly and didn't get anything wrong.
