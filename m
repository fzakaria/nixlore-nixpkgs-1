From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trayscale: support Darwin
Date: Sun, 28 Jan 2024 18:31:01 +0000
Message-ID: <284407.c1913683939@nixpkgs.nixlore.dev>
In-Reply-To: <284407@nixpkgs.nixlore.dev>
References: <284407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284407#issuecomment-1913683939
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to run with
```
*** Terminating app due to uncaught exception 'NSInternalInconsistencyException', reason: 'NSWindow should only be instantiated on the main thread!'
*** First throw call stack:
(
        0 CoreFoundation 0x000000018aa44570 __exceptionPreprocess + 176
        1 libobjc.A.dylib 0x000000018a535eb4 objc_exception_throw + 60
        2 CoreFoundation 0x000000018aa698bc _CFBundleGetValueForInfoKey + 0
        3 AppKit 0x000000018e1bb194 -[NSWindow _initContent:styleMask:backing:defer:contentView:] + 188
        4 AppKit 0x000000018e1bb0cc -[NSWindow initWithContentRect:styleMask:backing:defer:] + 48
        5 AppKit 0x000000018e978660 -[NSStatusBarWindow initForStatusItem:] + 112
        6 AppKit 0x000000018e97b0e8 -[NSStatusItem _initWithStatusBar:length:priority:systemInsertOrder:] + 312
        7 AppKit 0x000000018e3c2d24 -[NSStatusBar _statusItemWithLength:withPriority:] + 64
        8 .trayscale-wrapped 0x0000000104dcff20 -[AppDelegate applicationDidFinishLaunching:] + 64
        9 .trayscale-wrapped 0x0000000104dd09f0 nativeStart + 164
        10 .trayscale-wrapped 0x000000010490150c runtime.asmcgocall.abi0 + 124
)
libc++abi: terminating due to uncaught exception of type NSException
SIGABRT: abort
PC=0x18a8ba0dc m=7 sigcode=0
signal arrived during cgo execution
```
