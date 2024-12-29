From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperrogue: 13.0v -> 13.0w
Date: Sun, 29 Dec 2024 08:26:45 +0000
Message-ID: <367624.c2564651367@nixpkgs.nixlore.dev>
In-Reply-To: <367624@nixpkgs.nixlore.dev>
References: <367624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367624#issuecomment-2564651367
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure that this game is compatible with darwin ?
While it builds fine, it crashes at startup during the version check:
```
Executing versionCheckPhase
Did not find version 13.0w in the output of the command /nix/store/a9pq2lvv0vrhgk9rcvqj7p6kxmh4j2bx-hyperrogue-13.0w/bin/hyperrogue --version
*** Terminating app due to uncaught exception 'NSInternalInconsistencyException', reason: 'Critical error: required built-in appearance SystemAppearance not found'
*** First throw call stack:
(
        0   CoreFoundation                      0x000000019e7fae80 __exceptionPreprocess + 176
        1   libobjc.A.dylib                     0x000000019e2e2cd8 objc_exception_throw + 88
        2   CoreFoundation                      0x000000019e7fad70 +[NSException exceptionWithName:reason:userInfo:] + 0
        3   AppKit                              0x00000001a22bfa30 __33+[NSAppearance _initializeCoreUI]_block_invoke + 88
        4   libdispatch.dylib                   0x000000019e4ed5b4 _dispatch_client_callout + 20
        5   libdispatch.dylib                   0x000000019e4eee00 _dispatch_once_callout + 32
        6   AppKit                              0x00000001a22e05c0 +[NSAppearance _aquaAppearance] + 60
        7   AppKit                              0x00000001a22bf19c +[NSAppearance appearanceNamed:] + 32
        8   AppKit                              0x00000001a22be814 -[NSSystemAppearanceProxy init] + 124
        9   AppKit                              0x00000001a22be788 __38+[NSSystemAppearanceProxy systemProxy]_block_invoke + 24
        10  libdispatch.dylib                   0x000000019e4ed5b4 _dispatch_client_callout + 20
        11  libdispatch.dylib                   0x000000019e4eee00 _dispatch_once_callout + 32
        12  AppKit                              0x00000001a22be76c +[NSSystemAppearanceProxy systemProxy] + 64
        13  AppKit                              0x00000001a22be6f8 -[NSApplication(NSApplicationAppearance_Internal) _registerForAppearanceNotifications] + 32
        14  AppKit                              0x00000001a22bc314 -[NSApplication init] + 908
        15  AppKit                              0x00000001a22bbdbc +[NSApplication sharedApplication] + 128
        16  hyperrogue                          0x00000001031cbe90 main + 192
        17  dyld                                0x000000019e320274 start + 2840
)
libc++abi: terminating due to uncaught exception of type NSException
```
