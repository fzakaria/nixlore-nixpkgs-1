From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter326: init at 3.26.0-0.1pre
Date: Mon, 07 Oct 2024 16:53:56 +0000
Message-ID: <347124.c2397435683@nixpkgs.nixlore.dev>
In-Reply-To: <347124@nixpkgs.nixlore.dev>
References: <347124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347124#issuecomment-2397435683
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, it should be pointing to beta because we fetched it under the beta channel.

oh awesome

I tried using `flutter326` but can't create a project or build anything. is this an issue?

```
❯ flutter doctor
Doctor summary (to see all details, run flutter doctor -v):
[!] Flutter (Channel [user-branch], 0.0.0-unknown, on NixOS 24.11 (Vicuna) 6.6.52, locale en_IL)
    ! Flutter version 0.0.0-unknown on channel [user-branch] at
      /nix/store/8wjfnk3yggfhq8agys9hbg4r771qf18w-flutter-wrapped-3.26.0-0.1.pre-sdk-links
(...)
```

```
❯ flutter build linux --release
Resolving dependencies... 
Note: leak_tracker_flutter_testing is pinned to version 3.0.8 by flutter_test from the flutter SDK.
See https://dart.dev/go/sdk-version-pinning for details.

The current Flutter SDK version is 0.0.0-unknown.

Because every version of flutter_test from sdk depends on leak_tracker_flutter_testing >=2.0.3 which requires
  Flutter SDK version >=3.18.0-18.0.pre.54, flutter_test from sdk is forbidden.
So, because fluttertestproj depends on flutter_test from sdk, version solving failed.


You can try the following suggestion to make the pubspec resolve:
* Try using the Flutter SDK version: 3.24.3. 
Failed to update packages.
```

seems like it doesn't know the version of the sdk so it can't resolve dependencies
