From: "Andreas02-dev" <Andreas02-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Bug/regression` | Flutter SDK can't be found in Flutter 3.22
Date: Thu, 27 Jun 2024 16:49:09 +0000
Message-ID: <322871.c2195203720@nixpkgs.nixlore.dev>
In-Reply-To: <322871@nixpkgs.nixlore.dev>
References: <322871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322871#issuecomment-2195203720
X-GitHub-Login: Andreas02-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I have found the issue. As @maximoffua pointed out in https://github.com/maximoffua/flutter.nix/issues/19#issuecomment-2194391641, `flutter pub run ...` did work.

This lead me to look further into the Flutter source code, where we see that `flutter pub run` uses `PackagesForwardCommand` under the hood https://github.com/flutter/flutter/blob/ef34436402beaab4822a7306d9ffca17ebbdd2e3/packages/flutter_tools/lib/src/commands/packages.dart#L40C19-L40C41, with the description of running the pub tool in a Flutter context (https://github.com/flutter/flutter/blob/ef34436402beaab4822a7306d9ffca17ebbdd2e3/packages/flutter_tools/lib/src/commands/packages.dart#L124). Drilling deeper down, we see that the `runCommand` method calls `pub.interactively`. Looking at the default implementation reveals that it utilizes `_computePubCommand` which uses `Cache.flutterRoot` (https://github.com/flutter/flutter/blob/ef34436402beaab4822a7306d9ffca17ebbdd2e3/packages/flutter_tools/lib/src/dart/pub.dart#L548).

Putting 2 and 2 together, we find a patch in @maximoffua 's repository (https://github.com/maximoffua/flutter.nix/blob/main/pkgs/flutter/patches/flutter-pub-dart-override.patch) that modifies this part of Flutter in order for the `flutter pub` command to get the correct (containing the Flutter SDK) Dart SDK without using FlutterRoot.

Now that we know what makes `dart run` or `dart pub run` different from `flutter pub run`, it's trivial to find a solution.
For this, we look at https://github.com/flutter/flutter/blob/master/packages/flutter_tools/lib/src/cache.dart, which shows us we can allow Cache.flutterRoot to find the correct Flutter root path by setting the appropriately named environment variable `FLUTTER_ROOT` to point to "${pkgs.flutter}".

After setting this (https://github.com/Andreas02-dev/nixpkgs_flutter322_regression/blob/807dc5919b897e2f060726ae03ce05a8e64bee4a/fix/flake.nix#L24), we can now use `dart run build_runner doctor -v` in Flutter 3.22.

Now that we know what's happening and how we could solve it, we should figure out the best way to solve this: do we document that setting `FLUTTER_ROOT` is required for the `dart run` command to work with packages requiring the Flutter SDK, or do we try to patch this in somehow? I'm curious on what @maximoffua and the nixpkgs maintainers @babariviere @ericdallo @mkg20001 @RossComputerGuy @FlafyDev @hacker1024 think.
We can discuss this here, or create a thread. If we create a thread, I would appreciate it if I could be kept in the loop.

Looking forward to hearing from you,
Andreas
