From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL_compat: set rpath during installation; add tests
Date: Thu, 08 May 2025 18:21:44 +0000
Message-ID: <405305.c2863897017@nixpkgs.nixlore.dev>
In-Reply-To: <405305@nixpkgs.nixlore.dev>
References: <405305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405305#issuecomment-2863897017
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm running `nixpkgs-review-gha` but it may timeout if it causes too many rebuilds

Darwin runners fail during check phase with the error below. I can disable `checkPhase` for darwin as a workaround.
```
SDL_compat> Running phase: checkPhase
SDL_compat> 2025-05-08 17:48:22.864 testver[13927:50580] *** Terminating app due to uncaught exception 'NSInternalInconsistencyException', reason: 'Critical error: required built-in appearance SystemAppearance not found'
SDL_compat> *** First throw call stack:
SDL_compat> (
SDL_compat>     0   CoreFoundation                      0x00007ff80b8b60aa __exceptionPreprocess + 242
SDL_compat>     1   libobjc.A.dylib                     0x00007ff80b3db0b7 objc_exception_throw + 48
SDL_compat>     2   CoreFoundation                      0x00007ff80b8b5f10 +[NSException raise:format:] + 214
SDL_compat>     3   libdispatch.dylib                   0x00007ff80b5c2033 _dispatch_client_callout + 8
SDL_compat>     4   libdispatch.dylib                   0x00007ff80b5c3267 _dispatch_once_callout + 20
SDL_compat>     5   AppKit                              0x00007ff80e8c9d7d +[NSAppearance _aquaAppearance] + 52
SDL_compat>     6   AppKit                              0x00007ff80e8a67cc +[NSAppearance appearanceNamed:] + 21
SDL_compat>     7   AppKit                              0x00007ff80e8a60e6 -[NSSystemAppearanceProxy init] + 130
SDL_compat>     8   AppKit                              0x00007ff80e8a605b __38+[NSSystemAppearanceProxy systemProxy]_block_invoke + 16
SDL_compat>     9   libdispatch.dylib                   0x00007ff80b5c2033 _dispatch_client_callout + 8
SDL_compat>     10  libdispatch.dylib                   0x00007ff80b5c3267 _dispatch_once_callout + 20
SDL_compat>     11  AppKit                              0x00007ff80e8a6049 +[NSSystemAppearanceProxy systemProxy] + 42
SDL_compat>     12  AppKit                              0x00007ff80e8a5ff5 -[NSApplication(NSApplicationAppearance_Internal) _registerForAppearanceNotifications] + 34
SDL_compat>     13  AppKit                              0x00007ff80e8a3be7 -[NSApplication init] + 571
SDL_compat>     14  AppKit                              0x00007ff80e8a378e +[NSApplication sharedApplication] + 120
SDL_compat>     15  testver                             0x000000010037bc2e main + 302
SDL_compat>     16  dyld                                0x00007ff80b408418 start + 1896
SDL_compat> )
SDL_compat> libc++abi: terminating due to uncaught exception of type NSException
SDL_compat> /nix/store/q5v8ifvm6mymx6nzmhrwm5a5awxammc3-stdenv-darwin/setup: line 1771: 13927 Abort trap: 6           ./testver
```
