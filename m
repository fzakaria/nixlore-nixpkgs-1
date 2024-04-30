From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.2.4 -> 9.0.0
Date: Tue, 30 Apr 2024 19:38:52 +0000
Message-ID: <298097.c2086867557@nixpkgs.nixlore.dev>
In-Reply-To: <298097@nixpkgs.nixlore.dev>
References: <298097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298097#issuecomment-2086867557
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the advice from [the docs on using a newer SDK](https://github.com/NixOS/nixpkgs/blob/c4b3e961671c8dcc66a87f0a62d82eeff789fa0d/doc/stdenv/platform-notes.chapter.md) does not seem to work, or at least has other problems:

applying this patch onto this PR (after rebasing on nixos-unstable)
```diff
diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index a2b01272b1f3..7afca0cbd371 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -265,7 +265,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ eelco qyliss ];
     platforms = platforms.unix;
-    broken = stdenv.hostPlatform.system == "x86_64-darwin";
   }
   # toolsOnly: Does not have qemu-kvm and there's no main support tool
   // lib.optionalAttrs (!toolsOnly) {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eaa23105da40..398179be3fa2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34070,8 +34070,8 @@ with pkgs;
 
   eiskaltdcpp = libsForQt5.callPackage ../applications/networking/p2p/eiskaltdcpp { };
 
-  qemu = callPackage ../applications/virtualization/qemu {
-    inherit (darwin.apple_sdk.frameworks) CoreServices Cocoa Hypervisor vmnet;
+  qemu = darwin.apple_sdk_11_0.callPackage ../applications/virtualization/qemu {
+    inherit (darwin.apple_sdk_11_0.frameworks) CoreServices Cocoa Hypervisor vmnet;
     inherit (darwin.stubs) rez setfile;
     inherit (darwin) sigtool;
   };

```
results in these errors when building on x86_64-darwin
```
../hw/9pfs/9p-local.c:1084:11: error: call to undeclared function 'utimensat'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
1 error generated.
../hw/9pfs/9p.c:1691:36: error: use of undeclared identifier 'UTIME_NOW'
../hw/9pfs/9p.c:1694:32: error: use of undeclared identifier 'UTIME_OMIT'
../hw/9pfs/9p.c:1701:36: error: use of undeclared identifier 'UTIME_NOW'
../hw/9pfs/9p.c:1704:32: error: use of undeclared identifier 'UTIME_OMIT'
../hw/9pfs/9p.c:3508:32: error: use of undeclared identifier 'UTIME_OMIT'
../hw/9pfs/9p.c:3514:32: error: use of undeclared identifier 'UTIME_OMIT'
6 errors generated.
/nix/store/lab5b8cz2jwy112r6ikry36xhln2v9am-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h:522:55: error: function definition declared 'typedef'
/nix/store/lab5b8cz2jwy112r6ikry36xhln2v9am-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h:523:5: error: use of undeclared identifier 'NSOrderedAscending'
/nix/store/lab5b8cz2jwy112r6ikry36xhln2v9am-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h:524:5: error: use of undeclared identifier 'NSOrderedSame'
/nix/store/lab5b8cz2jwy112r6ikry36xhln2v9am-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h:525:5: error: use of undeclared identifier 'NSOrderedDescending'
/nix/store/lab5b8cz2jwy112r6ikry36xhln2v9am-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h:529:30: error: block pointer to non-function type is invalid
/nix/store/lab5b8cz2jwy112r6ikry36xhln2v9am-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h:529:29: error: nullability specifier '_Nonnull' cannot be applied to non-pointer type 'int'
/nix/store/lab5b8cz2jwy112r6ikry36xhln2v9am-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h:529:28: error: function cannot return function type 'int (id _Nonnull, id _Nonnull)'
/nix/store/lab5b8cz2jwy112r6ikry36xhln2v9am-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSValue.h:78:1: error: function cannot return function type 'NSComparisonResult' (aka 'int (int)')
/nix/store/lab5b8cz2jwy112r6ikry36xhln2v9am-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSValue.h:109:94: error: expected a version of the form 'major[.minor[.subminor]]'
/nix/store/lab5b8cz2jwy112r6ikry36xhln2v9am-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSValue.h:109:126: error: expected a version of the form 'major[.minor[.subminor]]'
/nix/store/lab5b8cz2jwy112r6ikry36xhln2v9am-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSValue.h:109:162: error: expected a version of the form 'major[.minor[.subminor]]'
/nix/store/lab5b8cz2jwy112r6ikry36xhln2v9am-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSValue.h:109:195: error: expected a version of the form 'major[.minor[.subminor]]'
/nix/store/lab5b8cz2jwy112r6ikry36xhln2v9am-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSOrderedCollectionChange.h:51:11: error: expected ';' after method prototype
/nix/store/lab5b8cz2jwy112r6ikry36xhln2v9am-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSArray.h:75:54: error: expected a type
/nix/store/lab5b8cz2jwy112r6ikry36xhln2v9am-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSArray.h:76:86: error: expected a type
/nix/store/lab5b8cz2jwy112r6ikry36xhln2v9am-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSArray.h:84:126: error: expected a type
/nix/store/lab5b8cz2jwy112r6ikry36xhln2v9am-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSArray.h:130:153: error: expected a version of the form 'major[.minor[.subminor]]'
+ (nullable NSArray<ObjectType> *)arrayWithContentsOfFile:(NSString *)path API_DEPRECATED_WITH_REPLACEMENT("arrayWithContentsOfURL:error:", macos(10.0, API_TO_BE_DEPRECATED), ios(2.0, API_TO_BE_DEPRECATED), watchos(2.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED));
/nix/store/lab5b8cz2jwy112r6ikry36xhln2v9am-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSArray.h:130:185: error: expected a version of the form 'major[.minor[.subminor]]'
+ (nullable NSArray<ObjectType> *)arrayWithContentsOfFile:(NSString *)path API_DEPRECATED_WITH_REPLACEMENT("arrayWithContentsOfURL:error:", macos(10.0, API_TO_BE_DEPRECATED), ios(2.0, API_TO_BE_DEPRECATED), watchos(2.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED));
/nix/store/lab5b8cz2jwy112r6ikry36xhln2v9am-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSArray.h:130:221: error: expected a version of the form 'major[.minor[.subminor]]'
+ (nullable NSArray<ObjectType> *)arrayWithContentsOfFile:(NSString *)path API_DEPRECATED_WITH_REPLACEMENT("arrayWithContentsOfURL:error:", macos(10.0, API_TO_BE_DEPRECATED), ios(2.0, API_TO_BE_DEPRECATED), watchos(2.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED));
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
```
