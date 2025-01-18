From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libretrack
Date: Sat, 18 Jan 2025 22:37:39 +0000
Message-ID: <317043.c2600219600@nixpkgs.nixlore.dev>
In-Reply-To: <317043@nixpkgs.nixlore.dev>
References: <317043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317043#issuecomment-2600219600
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it to build but I get a blank screen when trying to launch the app, @proninyaroslav sorry for the random ping but could you help me understand this error, I'm not a flutter dev.

Error:
```
[ERROR:build/flutter-engine-source-cb4b5fff73850b2e42bd4de7cb9a4310a78ac40d-x86_64-linux-x86_64-linux/src/flutter/runtime/dart_vm_initializer.cc(40)] Unhandled Exception: Bad state: GetIt: Object/factory with type NotificationManager is not registered inside GetIt.
(Did you accidentally do GetIt sl=GetIt.instance(); instead of GetIt sl=GetIt.instance;
Did you forget to register it?)
*** *** *** *** *** *** *** *** *** *** *** *** *** *** *** ***
pid: 340464, tid: 140684811036352, name io.flutter.ui
os: linux arch: x64 comp: no sim: no
build_id: '1e65b9bab73b7b466b321524d59441c8'
isolate_dso_base: 7ff3a076c000, vm_dso_base: 7ff3a076c000
isolate_instructions: 7ff3a0aaae40, vm_instructions: 7ff3a0aa4000
    #00 abs 00007ff3a0cf43dd virt 00000000005883dd _kDartIsolateSnapshotInstructions+0x24959d
    #01 abs 00007ff3a0cf3ecc virt 0000000000587ecc _kDartIsolateSnapshotInstructions+0x24908c
    #02 abs 00007ff3a0cf3e45 virt 0000000000587e45 _kDartIsolateSnapshotInstructions+0x249005
    #03 abs 00007ff3a0fd1b9b virt 0000000000865b9b _kDartIsolateSnapshotInstructions+0x526d5b
    #04 abs 00007ff3a0ff1d17 virt 0000000000885d17 _kDartIsolateSnapshotInstructions+0x546ed7
    #05 abs 00007ff3a0ef98ff virt 000000000078d8ff _kDartIsolateSnapshotInstructions+0x44eabf
    #06 abs 00007ff3a0ba4dc5 virt 0000000000438dc5 _kDartIsolateSnapshotInstructions+0xf9f85
    #07 abs 00007ff3a0aaec72 virt 0000000000342c72 _kDartIsolateSnapshotInstructions+0x3e32
    #08 abs 00007ff3a0f731f2 virt 00000000008071f2 _kDartIsolateSnapshotInstructions+0x4c83b2
    #09 abs 00007ff3a0fd2758 virt 0000000000866758 _kDartIsolateSnapshotInstructions+0x527918
    #10 abs 00007ff3a0fd251c virt 000000000086651c _kDartIsolateSnapshotInstructions+0x5276dc
    #11 abs 00007ff3a0f6a3a4 virt 00000000007fe3a4 _kDartIsolateSnapshotInstructions+0x4bf564
    #12 abs 00007ff3a0ab7f35 virt 000000000034bf35 _kDartIsolateSnapshotInstructions+0xd0f5
    #13 abs 00007ff3a0ab800e virt 000000000034c00e _kDartIsolateSnapshotInstructions+0xd1ce
    #14 abs 00007ff3a0f61d48 virt 00000000007f5d48 _kDartIsolateSnapshotInstructions+0x4b6f08
<asynchronous suspension>
```
Package:
```nix
{
  lib,
  fetchFromGitHub,
  flutterPackages-source,
  libappindicator,
}:

flutterPackages-source.stable.buildFlutterApplication rec {
  pname = "libretrack";
  version = "1.7.0";

  src = fetchFromGitHub {
    owner = "proninyaroslav";
    repo = "libretrack";
    tag = version;
    hash = "sha256-USZ243M/0SOvlYns66zkhDQCuq+kgEWYdBZN3iBF9SA=";
  };

  pubspecLock = lib.importJSON ./pubspec.lock.json;
  gitHashes = {
    "receive_sharing_intent" = "sha256-YsvnLOZvYZMyKx3J596Q3/hY2Fn/AFT6nhLTTHdMFOE=";
  };

  postPatch = ''
    substituteInPlace linux/CMakeLists.txt \
     --replace-fail 'find_library(APPINDICATOR_LIBRARY NAMES appindicator3)' 'find_library(${libappindicator} NAMES appindicator3)' \
     --replace-fail 'target_link_libraries(''${BINARY_NAME} PRIVATE ''${APPINDICATOR_LIBRARY})' 'target_link_libraries(''${BINARY_NAME} PRIVATE ${libappindicator}/lib/libappindicator3.so)'
  '';

  nativeBuildInputs = [
    libappindicator
  ];
}
```
