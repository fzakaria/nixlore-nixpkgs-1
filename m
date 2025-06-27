From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add darwin support
Date: Fri, 27 Jun 2025 13:53:55 +0000
Message-ID: <420528.c3013168716@nixpkgs.nixlore.dev>
In-Reply-To: <420528@nixpkgs.nixlore.dev>
References: <420528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420528#issuecomment-3013168716
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running godot in the sandbox (e.g. for the export test) results in:

```
error: builder for '/nix/store/y673bb4gv9llg7i3vnfdjqc0x62i2wn3-godot-template-4.4.1-stable-export.drv' failed with exit code 134;
       last 25 log lines:
       > *** Terminating app due to uncaught exception 'NSInternalInconsistencyException', reason: 'Critical error: required built-in appearance SystemAppearance not found'
       > *** First throw call stack:
       > (
       >   0   CoreFoundation                      0x000000018be0eca0 __exceptionPreprocess + 176
       >  1   libobjc.A.dylib                     0x000000018b8d2b90 objc_exception_throw + 88
       >    2   CoreFoundation                      0x000000018be0eb90 +[NSException exceptionWithName:reason:userInfo:] + 0
       >        3   AppKit                              0x000000018fc9252c __33+[NSAppearance _initializeCoreUI]_block_invoke + 88
       >      4   libdispatch.dylib                   0x000000018bb1485c _dispatch_client_callout + 16
       >        5   libdispatch.dylib                   0x000000018bafda28 _dispatch_once_callout + 32
       >  6   AppKit                              0x000000018fcb31f0 +[NSAppearance _aquaAppearance] + 60
       >         7   AppKit                              0x000000018fc91c94 +[NSAppearance appearanceNamed:] + 32
       >        8   AppKit                              0x000000018fc912e4 -[NSSystemAppearanceProxy init] + 124
       >        9   AppKit                              0x000000018fc91258 __38+[NSSystemAppearanceProxy systemProxy]_block_invoke + 24
       >         10  libdispatch.dylib                   0x000000018bb1485c _dispatch_client_callout + 16
       >        11  libdispatch.dylib                   0x000000018bafda28 _dispatch_once_callout + 32
       >  12  AppKit                              0x000000018fc91234 +[NSSystemAppearanceProxy systemProxy] + 60
       >  13  AppKit                              0x000000018fc911c4 -[NSApplication(NSApplicationAppearance_Internal) _registerForAppearanceNotifications] + 32
       >  14  AppKit                              0x000000018fc8ee1c -[NSApplication init] + 908
       >  15  AppKit                              0x000000018fc8e8c4 +[NSApplication sharedApplication] + 128
       >     16  godot.macos.editor.arm64            0x000000010030c49c _ZN8OS_MacOSC2Ev + 784
       >       17  godot.macos.editor.arm64            0x000000010034273c main + 172
       >   18  dyld                                0x000000018b912b98 start + 6076
       > )
       > libc++abi: terminating due to uncaught exception of type NSException
       > /nix/store/h2mfmyzgdjlym84291gqz1v8cc9bsjcw-stdenv-darwin/setup: line 1776: 79585 Abort trap: 6           godot --headless --build-solutions -s create-scene.gd
```
