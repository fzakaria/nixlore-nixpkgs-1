From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: 1.5.2 -> 1.5.3
Date: Thu, 16 May 2024 06:18:48 +0000
Message-ID: <312009.c2114117104@nixpkgs.nixlore.dev>
In-Reply-To: <312009@nixpkgs.nixlore.dev>
References: <312009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312009#issuecomment-2114117104
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank maybe you'd be interested in debugging this darwin error? (quoting from ofborg):
```
[5/196] CXX src/base/files/file_path.o
FAILED: src/base/files/file_path.o 
/nix/store/wwnp9d8d49admbisd6m4s71adwnfsv8v-Toolchains/XcodeDefault.xctoolchain/bin/clang++ -MMD -MF src/base/files/file_path.o.d -I../../../../src/3rdparty/gn/src -I. -DNO_LAST_COMMIT_POSITION -DNDEBUG -O3 -isysroot /nix/store/kq41sxgb8yiksxalqpdga6n63x494y6r-xcodebuild-0.1.2-pre/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk -fdata-sections -ffunction-sections -Werror -D_FILE_OFFSET_BITS=64 -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -pthread -pipe -fno-exceptions -fno-rtti -fdiagnostics-color -Wall -Wextra -Wno-unused-parameter -Wextra-semi -Wundef -std=c++17 -mmacosx-version-min=10.9 -c ../../../../src/3rdparty/gn/src/base/files/file_path.cc -o src/base/files/file_path.o
In file included from ../../../../src/3rdparty/gn/src/base/files/file_path.cc:19:
In file included from ../../../../src/3rdparty/gn/src/base/mac/scoped_cftyperef.h:8:
In file included from /nix/store/pzfpgshpdailjfqvh48sh12ayix10l4s-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
In file included from /nix/store/pzfpgshpdailjfqvh48sh12ayix10l4s-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:
In file included from /nix/store/pzfpgshpdailjfqvh48sh12ayix10l4s-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:
/nix/store/pzfpgshpdailjfqvh48sh12ayix10l4s-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1189:83: error: expected ','
    kCFURLBookmarkCreationWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0))  API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 11 ), // Mac OS X 10.7.3 and later, include information in the bookmark data which allows the same sandboxed process to access the resource after being relaunched
                                                                                  ^
/nix/store/pzfpgshpdailjfqvh48sh12ayix10l4s-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1190:98: error: expected ','
    kCFURLBookmarkCreationSecurityScopeAllowOnlyReadAccess API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 12 ), // Mac OS X 10.7.3 and later, if used with kCFURLBookmarkCreationWithSecurityScope, at resolution time only read access to the resource will be granted
                                                                                                 ^
/nix/store/pzfpgshpdailjfqvh48sh12ayix10l4s-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1200:85: error: expected ','
    kCFURLBookmarkResolutionWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 10 ), // Mac OS X 10.7.3 and later, use the secure information included at creation time to provide the ability to access the resource in a sandboxed process.
                                                                                    ^
3 errors generated.
```
