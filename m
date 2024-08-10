From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Sat, 10 Aug 2024 16:59:26 +0000
Message-ID: <333546.c2282209960@nixpkgs.nixlore.dev>
In-Reply-To: <333546@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#issuecomment-2282209960
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matteo-pacini I went and added all of them, but still same issue, weirdly enough every time I try to build it gives different error even if nothing was changed once will be 

`Ditto ./Stats-errkzjlgwieyrecnhkbyzyvumguw/Build/Products/Release/Kit.bundle/Contents/Modules/Kit.swiftmodule/arm64.swiftmodule ./Stats-errkzjlgwieyrecnhkbyzyvumguw/Build/Intermediates/Stats.build/Release/Kit.build/Objects-normal/arm64/Kit.swiftmodule` 

another time will be `./Stats-errkzjlgwieyrecnhkbyzyvumguw/Build/Intermediates/Stats.build/Release/Kit.build/DerivedSources/Kit-Swift.h ./Stats-errkzjlgwieyrecnhkbyzyvumguw/Build/Intermediates/Stats.build/Release/Kit.build/Objects-normal/arm64/Kit-Swift.h` 

or `CompileC ./Stats-errkzjlgwieyrecnhkbyzyvumguw/Build/Intermediates/Stats.build/Release/Kit.build/Objects-normal/arm64/lldb.o Kit/lldb/lldb.m normal arm64 objective-c++ com.apple.compilers.llvm.clang.1_0.compiler`

These are the frameworks I added:

```
darwin.apple_sdk_11_0.frameworks.AppKit
darwin.apple_sdk_11_0.frameworks.Cocoa
darwin.apple_sdk_11_0.frameworks.CoreBluetooth
darwin.apple_sdk_11_0.frameworks.CoreWLAN
darwin.apple_sdk_11_0.frameworks.DeveloperToolsSupport
darwin.apple_sdk_11_0.frameworks.DiskArbitration
darwin.apple_sdk_11_0.frameworks.Foundation
darwin.apple_sdk_11_0.frameworks.IOBluetooth
darwin.apple_sdk_11_0.frameworks.IOKit
darwin.apple_sdk_11_0.frameworks.SensorKit
darwin.apple_sdk_11_0.frameworks.ServiceManagement
darwin.apple_sdk_11_0.frameworks.SwiftUI
darwin.apple_sdk_11_0.frameworks.SystemConfiguration
darwin.apple_sdk_11_0.frameworks.UserNotifications
darwin.apple_sdk_11_0.frameworks.WidgetKit
```

*(I tried `apple_sdk` too no difference...)*

Interestingly, even if I remove `ditto` from the Makefile, it still gets invoked...
