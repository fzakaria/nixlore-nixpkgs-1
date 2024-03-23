From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockutil: 3.0.2 -> 3.1.3 and refactor to build from source
Date: Sat, 23 Mar 2024 19:17:28 +0000
Message-ID: <293032.c2016580240@nixpkgs.nixlore.dev>
In-Reply-To: <293032@nixpkgs.nixlore.dev>
References: <293032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293032#issuecomment-2016580240
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❓ Is such a refactoring to build a package from source desirable from this project's point of view or less so?

Certainly 🙌 building from source is vastly preferred in nixpkgs.  Thank you.

The build fails here on a x86_64-darwin machine. If you don't want to bother fixing it, I would vote in favour of leaving x86_64-darwin as-is, i.e. from binary distribution, and only building aarch64-darwin from source. That's an improvement over the status quo so I don't see why we can't merge that PR. It will help get this PR unstuck.
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/ic2jmh6kml5q8jkpjx2cw8633vl19ci8-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: -j 8 -c release
warning: /var/empty/Library/org.swift.swiftpm/configuration is not accessible or not writable, disabling user-level cache features.
warning: /var/empty/Library/org.swift.swiftpm/security is not accessible or not writable, disabling user-level cache features.
warning: /var/empty/Library/Caches/org.swift.swiftpm is not accessible or not writable, disabling user-level cache features.
warning: 'source': failed loading cached manifest for 'source': Error Domain=NSCocoaErrorDomain Code=4 "The file “manifests” doesn’t exist." UserInfo={NSFilePath=/var/empty/Library/Caches/org.swift.swiftpm/manifests, NSUnderlyingError=0x600000325a70 {Error Domain=NSPOSIXErrorDomain Code=2 "No such file or directory"}}
warning: 'source': failed closing cache: Error Domain=NSCocoaErrorDomain Code=4 "The file “manifests” doesn’t exist." UserInfo={NSFilePath=/var/empty/Library/Caches/org.swift.swiftpm/manifests, NSUnderlyingError=0x60000032cc00 {Error Domain=NSPOSIXErrorDomain Code=2 "No such file or directory"}}
error: 'source': Invalid manifest (compiled with: ["/nix/store/1qsla4y609qpkgx9m7zf822373449p42-swift-wrapper-5.8/bin/swiftc", "-vfsoverlay", "/private/tmp/nix-build-dockutil-3.1.3.drv-0/TemporaryDirectory.q5EXTD/vfs.yaml", "-L", "/nix/store/lmfa1dh3d05sviwsg09j31awbq8plbpk-swiftpm-5.8/lib/swift/pm/ManifestAPI", "-lPackageDescription", "-Xlinker", "-rpath", "-Xlinker", "/nix/store/lmfa1dh3d05sviwsg09j31awbq8plbpk-swiftpm-5.8/lib/swift/pm/ManifestAPI", "-target", "x86_64-apple-macosx10.15.4", "-sdk", "/nix/store/dlvfnh3bb6377rspwnmb51365bds19s8-SDKs/MacOSX10.15.sdk", "-F", "/nix/store/bh4il2n6gzllja8r5h5gffc0l05ipx9c-Platforms/MacOSX.platform/Developer/Library/Frameworks", "-I", "/nix/store/bh4il2n6gzllja8r5h5gffc0l05ipx9c-Platforms/MacOSX.platform/Developer/usr/lib", "-L", "/nix/store/bh4il2n6gzllja8r5h5gffc0l05ipx9c-Platforms/MacOSX.platform/Developer/usr/lib", "-swift-version", "5", "-I", "/nix/store/lmfa1dh3d05sviwsg09j31awbq8plbpk-swiftpm-5.8/lib/swift/pm/ManifestAPI", "-sdk", "/nix/store/dlvfnh3bb6377rspwnmb51365bds19s8-SDKs/MacOSX10.15.sdk", "-package-description-version", "5.5.0", "/private/tmp/nix-build-dockutil-3.1.3.drv-0/source/Package.swift", "-o", "/private/tmp/nix-build-dockutil-3.1.3.drv-0/TemporaryDirectory.3KUHsE/source-manifest"])
error: compile command failed due to signal 8 (use -v to see invocation)
<unknown>:0: warning: overriding '-mmacos-version-min=10.12' option with '-target x86_64-apple-macosx10.15.4'
/nix/store/bzw6829m02wq354m5z84qkcwj2d4h26q-apple-framework-Combine-11.0.0/Library/Frameworks/Combine.framework/Modules/Combine.swiftmodule/x86_64-apple-macos.swiftinterface:4:8: error: cannot load underlying module for 'Darwin'
import Darwin
       ^
/nix/store/s1cgr47ik0j2dfl51w1blpxjqafi4pph-apple-framework-Foundation-11.0.0/lib/swift/Foundation.swiftmodule/x86_64-apple-macos.swiftinterface:4:8: error: failed to build module 'Combine'; this SDK is not supported by the compiler (the SDK is built with 'Apple Swift version 5.3.1 (swiftlang-1200.2.41 clang-1200.0.32.8)', while this compiler is 'Swift version 5.8 (swift-5.8-RELEASE)'). Please select a toolchain which matches the SDK.
import Combine
       ^
/nix/store/bzw6829m02wq354m5z84qkcwj2d4h26q-apple-framework-Combine-11.0.0/Library/Frameworks/Combine.framework/Modules/Combine.swiftmodule/x86_64-apple-macos.swiftinterface:4:8: error: cannot load underlying module for 'Darwin'
import Darwin
       ^
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "Headers/CoreFoundation.h"
        ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
#include <CoreFoundation/CFPropertyList.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:
#include <CoreFoundation/CFStream.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:
#include <CoreFoundation/CFURL.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1189:83: error: expected ','
    kCFURLBookmarkCreationWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0))  API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 11 ), // Mac OS X 10.7.3 and later, include information in the bookmark data which allows the same sandboxed process to access the resource after being relaunched
                                                                                  ^
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "Headers/CoreFoundation.h"
        ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
#include <CoreFoundation/CFPropertyList.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:
#include <CoreFoundation/CFStream.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:
#include <CoreFoundation/CFURL.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1190:98: error: expected ','
    kCFURLBookmarkCreationSecurityScopeAllowOnlyReadAccess API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 12 ), // Mac OS X 10.7.3 and later, if used with kCFURLBookmarkCreationWithSecurityScope, at resolution time only read access to the resource will be granted
                                                                                                 ^
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "Headers/CoreFoundation.h"
        ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
#include <CoreFoundation/CFPropertyList.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:
#include <CoreFoundation/CFStream.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:
#include <CoreFoundation/CFURL.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1200:85: error: expected ','
    kCFURLBookmarkResolutionWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 10 ), // Mac OS X 10.7.3 and later, use the secure information included at creation time to provide the ability to access the resource in a sandboxed process.
                                                                                    ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/lib/swift/CoreFoundation.swiftmodule/x86_64-apple-macos.swiftinterface:4:19: error: could not build Objective-C module 'CoreFoundation'
@_exported import CoreFoundation
                  ^
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "Headers/CoreFoundation.h"
        ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
#include <CoreFoundation/CFPropertyList.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:
#include <CoreFoundation/CFStream.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:
#include <CoreFoundation/CFURL.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1189:83: error: expected ','
    kCFURLBookmarkCreationWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0))  API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 11 ), // Mac OS X 10.7.3 and later, include information in the bookmark data which allows the same sandboxed process to access the resource after being relaunched
                                                                                  ^
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "Headers/CoreFoundation.h"
        ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
#include <CoreFoundation/CFPropertyList.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:
#include <CoreFoundation/CFStream.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:
#include <CoreFoundation/CFURL.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1190:98: error: expected ','
    kCFURLBookmarkCreationSecurityScopeAllowOnlyReadAccess API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 12 ), // Mac OS X 10.7.3 and later, if used with kCFURLBookmarkCreationWithSecurityScope, at resolution time only read access to the resource will be granted
                                                                                                 ^
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "Headers/CoreFoundation.h"
        ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
#include <CoreFoundation/CFPropertyList.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:
#include <CoreFoundation/CFStream.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:
#include <CoreFoundation/CFURL.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1200:85: error: expected ','
    kCFURLBookmarkResolutionWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 10 ), // Mac OS X 10.7.3 and later, use the secure information included at creation time to provide the ability to access the resource in a sandboxed process.
                                                                                    ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/lib/swift/CoreFoundation.swiftmodule/x86_64-apple-macos.swiftinterface:4:19: error: could not build Objective-C module 'CoreFoundation'
@_exported import CoreFoundation
                  ^
/nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h:12:10: note: while building module 'CoreFoundation' imported from /nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h:12:
#include <CoreFoundation/CFBase.h>
         ^
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "Headers/CoreFoundation.h"
        ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
#include <CoreFoundation/CFPropertyList.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:
#include <CoreFoundation/CFStream.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:
#include <CoreFoundation/CFURL.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1189:83: error: expected ','
    kCFURLBookmarkCreationWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0))  API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 11 ), // Mac OS X 10.7.3 and later, include information in the bookmark data which allows the same sandboxed process to access the resource after being relaunched
                                                                                  ^
/nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h:12:10: note: while building module 'CoreFoundation' imported from /nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h:12:
#include <CoreFoundation/CFBase.h>
         ^
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "Headers/CoreFoundation.h"
        ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
#include <CoreFoundation/CFPropertyList.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:
#include <CoreFoundation/CFStream.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:
#include <CoreFoundation/CFURL.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1190:98: error: expected ','
    kCFURLBookmarkCreationSecurityScopeAllowOnlyReadAccess API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 12 ), // Mac OS X 10.7.3 and later, if used with kCFURLBookmarkCreationWithSecurityScope, at resolution time only read access to the resource will be granted
                                                                                                 ^
/nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h:12:10: note: while building module 'CoreFoundation' imported from /nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h:12:
#include <CoreFoundation/CFBase.h>
         ^
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "Headers/CoreFoundation.h"
        ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
#include <CoreFoundation/CFPropertyList.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:
#include <CoreFoundation/CFStream.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:
#include <CoreFoundation/CFURL.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1200:85: error: expected ','
    kCFURLBookmarkResolutionWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 10 ), // Mac OS X 10.7.3 and later, use the secure information included at creation time to provide the ability to access the resource in a sandboxed process.
                                                                                    ^
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "Headers/CoreGraphics.h"
        ^
/nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CoreGraphics.h:8:10: note: in file included from /nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CoreGraphics.h:8:
#include <CoreGraphics/CGBase.h>
         ^
/nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h:12:10: error: could not build module 'CoreFoundation'
#include <CoreFoundation/CFBase.h>
         ^
/nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGDisplayConfiguration.h:12:10: note: while building module 'IOKit' imported from /nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGDisplayConfiguration.h:12:
#include <IOKit/IOKitLib.h>
         ^
<module-includes>:4:9: note: in file included from <module-includes>:4:
#import "Headers/IOCFBundle.h"
        ^
/nix/store/lnjjckvhwdkf130b0ianysgsjh5621zb-apple-framework-IOKit-11.0.0/Library/Frameworks/IOKit.framework/Headers/IOCFBundle.h:26:10: error: could not build module 'CoreFoundation'
#include <CoreFoundation/CoreFoundation.h>
         ^
/nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/lib/swift/CoreGraphics.swiftmodule/x86_64-apple-macos.swiftinterface:4:19: error: could not build Objective-C module 'CoreGraphics'
@_exported import CoreGraphics
                  ^
/nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h:12:10: note: while building module 'CoreFoundation' imported from /nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h:12:
#include <CoreFoundation/CFBase.h>
         ^
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "Headers/CoreFoundation.h"
        ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
#include <CoreFoundation/CFPropertyList.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:
#include <CoreFoundation/CFStream.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:
#include <CoreFoundation/CFURL.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1189:83: error: expected ','
    kCFURLBookmarkCreationWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0))  API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 11 ), // Mac OS X 10.7.3 and later, include information in the bookmark data which allows the same sandboxed process to access the resource after being relaunched
                                                                                  ^
/nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h:12:10: note: while building module 'CoreFoundation' imported from /nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h:12:
#include <CoreFoundation/CFBase.h>
         ^
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "Headers/CoreFoundation.h"
        ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
#include <CoreFoundation/CFPropertyList.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:
#include <CoreFoundation/CFStream.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:
#include <CoreFoundation/CFURL.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1190:98: error: expected ','
    kCFURLBookmarkCreationSecurityScopeAllowOnlyReadAccess API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 12 ), // Mac OS X 10.7.3 and later, if used with kCFURLBookmarkCreationWithSecurityScope, at resolution time only read access to the resource will be granted
                                                                                                 ^
/nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h:12:10: note: while building module 'CoreFoundation' imported from /nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h:12:
#include <CoreFoundation/CFBase.h>
         ^
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "Headers/CoreFoundation.h"
        ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
#include <CoreFoundation/CFPropertyList.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:
#include <CoreFoundation/CFStream.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:10: note: in file included from /nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:
#include <CoreFoundation/CFURL.h>
         ^
/nix/store/ngq214fhzidx3lkhrlddsfpnqp3ni53k-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1200:85: error: expected ','
    kCFURLBookmarkResolutionWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 10 ), // Mac OS X 10.7.3 and later, use the secure information included at creation time to provide the ability to access the resource in a sandboxed process.
                                                                                    ^
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "Headers/CoreGraphics.h"
        ^
/nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CoreGraphics.h:8:10: note: in file included from /nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CoreGraphics.h:8:
#include <CoreGraphics/CGBase.h>
         ^
/nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h:12:10: error: could not build module 'CoreFoundation'
#include <CoreFoundation/CFBase.h>
         ^
/nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGDisplayConfiguration.h:12:10: note: while building module 'IOKit' imported from /nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGDisplayConfiguration.h:12:
#include <IOKit/IOKitLib.h>
         ^
<module-includes>:4:9: note: in file included from <module-includes>:4:
#import "Headers/IOCFBundle.h"
        ^
/nix/store/lnjjckvhwdkf130b0ianysgsjh5621zb-apple-framework-IOKit-11.0.0/Library/Frameworks/IOKit.framework/Headers/IOCFBundle.h:26:10: error: could not build module 'CoreFoundation'
#include <CoreFoundation/CoreFoundation.h>
         ^
/nix/store/m2mc1gk9wlwq079cmd1wp03dl2v27glj-apple-framework-CoreGraphics-11.0.0/lib/swift/CoreGraphics.swiftmodule/x86_64-apple-macos.swiftinterface:4:19: error: could not build Objective-C module 'CoreGraphics'
@_exported import CoreGraphics
                  ^
Please submit a bug report (https://swift.org/contributing/#reporting-bugs) and include the crash backtrace.
Stack dump:
0.	/nix/store/y29n1if81nkx2gy37ir7jrhbcdaxn4lf-clang-wrapper-16.0.6/resource-root/include/emmintrin.h:47:76: current parser token ';'
Stack dump without symbol names (ensure you have llvm-symbolizer in your PATH or set the environment var `LLVM_SYMBOLIZER_PATH` to point to it):
0  .swift-frontend-wrapped  0x00000001108f974b llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) + 59
1  .swift-frontend-wrapped  0x00000001108f8678 llvm::sys::RunSignalHandlers() + 248
2  .swift-frontend-wrapped  0x00000001108f9e43 SignalHandler(int) + 355
3  libsystem_platform.dylib 0x00007ff81d461dfd _sigtramp + 29
4  libsystem_platform.dylib 0x00007000073c9530 _sigtramp + 18446726515513522000
5  .swift-frontend-wrapped  0x000000010f83047e processTypeAttrs((anonymous namespace)::TypeProcessingState&, clang::QualType&, TypeAttrLocation, clang::ParsedAttributesView const&) + 5550
6  .swift-frontend-wrapped  0x000000010f828a87 GetFullTypeForDeclarator((anonymous namespace)::TypeProcessingState&, clang::QualType, clang::TypeSourceInfo*) + 22983
7  .swift-frontend-wrapped  0x000000010f81fe0c clang::Sema::GetTypeForDeclarator(clang::Declarator&, clang::Scope*) + 716
8  .swift-frontend-wrapped  0x000000010f1dc1b5 clang::Sema::HandleDeclarator(clang::Scope*, clang::Declarator&, llvm::MutableArrayRef<clang::TemplateParameterList*>) + 1173
9  .swift-frontend-wrapped  0x000000010f1dbcca clang::Sema::ActOnDeclarator(clang::Scope*, clang::Declarator&) + 26
10 .swift-frontend-wrapped  0x000000010ed88044 clang::Parser::ParseDeclarationAfterDeclaratorAndAttributes(clang::Declarator&, clang::Parser::ParsedTemplateInfo const&, clang::Parser::ForRangeInit*) + 148
11 .swift-frontend-wrapped  0x000000010ed85d52 clang::Parser::ParseDeclGroup(clang::ParsingDeclSpec&, clang::DeclaratorContext, clang::SourceLocation*, clang::Parser::ForRangeInit*) + 882
12 .swift-frontend-wrapped  0x000000010ed7f2a6 clang::Parser::ParseSimpleDeclaration(clang::DeclaratorContext, clang::SourceLocation&, clang::ParsedAttributes&, bool, clang::Parser::ForRangeInit*, clang::SourceLocation*) + 758
13 .swift-frontend-wrapped  0x000000010ed7ebe2 clang::Parser::ParseDeclaration(clang::DeclaratorContext, clang::SourceLocation&, clang::ParsedAttributes&, clang::SourceLocation*) + 370
14 .swift-frontend-wrapped  0x000000010ee4333b clang::Parser::ParseExternalDeclaration(clang::ParsedAttributes&, clang::ParsingDeclSpec*) + 203
15 .swift-frontend-wrapped  0x000000010ee41965 clang::Parser::ParseTopLevelDecl(clang::OpaquePtr<clang::DeclGroupRef>&, clang::Sema::ModuleImportState&) + 853
16 .swift-frontend-wrapped  0x000000010ed696de clang::ParseAST(clang::Sema&, bool, bool) + 798
17 .swift-frontend-wrapped  0x000000010eb5dfa8 clang::FrontendAction::Execute() + 104
18 .swift-frontend-wrapped  0x000000010ead2e3c clang::CompilerInstance::ExecuteAction(clang::FrontendAction&) + 860
19 .swift-frontend-wrapped  0x000000010eaddd60 void llvm::function_ref<void ()>::callback_fn<compileModuleImpl(clang::CompilerInstance&, clang::SourceLocation, llvm::StringRef, clang::FrontendInputFile, llvm::StringRef, llvm::StringRef, llvm::function_ref<void (clang::CompilerInstance&)>, llvm::function_ref<void (clang::CompilerInstance&)>)::$_7>(long) + 144
20 .swift-frontend-wrapped  0x0000000110839cc3 llvm::CrashRecoveryContext::RunSafely(llvm::function_ref<void ()>) + 227
21 .swift-frontend-wrapped  0x0000000110839df0 RunSafelyOnThread_Dispatch(void*) + 48
22 .swift-frontend-wrapped  0x0000000110839f1f void* llvm::thread::ThreadProxy<std::__1::tuple<void (*)(void*), (anonymous namespace)::RunSafelyOnThreadInfo*> >(void*) + 15
23 libsystem_pthread.dylib  0x00007ff81d44c4e1 _pthread_start + 125
24 libsystem_pthread.dylib  0x00007ff81d447f6b thread_start + 15 
```
