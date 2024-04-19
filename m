From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: fix dotnet executables in darwin sandbox
Date: Fri, 19 Apr 2024 12:00:06 +0000
Message-ID: <290684.c2066423033@nixpkgs.nixlore.dev>
In-Reply-To: <290684@nixpkgs.nixlore.dev>
References: <290684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290684#issuecomment-2066423033
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anpin I'll try to explain what I've found so far.  I'm trying to do this on the community builder machine, where I don't have root access, so I'm struggling a little and I could use some advice from someone with more darwin experience...

`/usr/lib/libicucore.A.dylib` is what gets loaded normally (with no `DYLD_LIBRARY_PATH`).  Output from `DYLD_PRINT_LIBRARIES`:
```
dyld[75288]: <D0BC2C11-DDA3-3838-BCE6-0F93949BCB33> /nix/store/crd6xvq7mpb8kx66mhh1chmssj8wp8c1-dotnet-runtime-6.0.29/host/fxr/6.0.29/libhostfxr.dylib
dyld[75288]: <380FA845-7677-3BFE-AF03-621808AFDB75> /nix/store/crd6xvq7mpb8kx66mhh1chmssj8wp8c1-dotnet-runtime-6.0.29/shared/Microsoft.NETCore.App/6.0.29/libhostpolicy.dylib
dyld[75288]: <575D9D76-C3D0-36CF-8BAF-653C0AB173A2> /nix/store/crd6xvq7mpb8kx66mhh1chmssj8wp8c1-dotnet-runtime-6.0.29/shared/Microsoft.NETCore.App/6.0.29/libcoreclr.dylib
dyld[75288]: <1B93A4D2-DB73-3F3B-A726-C8EACC5128E0> /System/Library/Frameworks/Foundation.framework/Versions/C/Foundation
dyld[75288]: <33908A83-098F-3437-973E-FB848C4F39DF> /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
dyld[75288]: <AE7454CD-FDF4-3151-A0F8-67A64A331064> /System/Library/PrivateFrameworks/CoreAutoLayout.framework/Versions/A/CoreAutoLayout
dyld[75288]: <7E12A3B1-3C5B-3E1E-A2C7-D0436242A012> /System/Library/Frameworks/SystemConfiguration.framework/Versions/A/SystemConfiguration
dyld[75288]: <6C4F90C2-6EFC-3551-8150-285D3D954E15> /usr/lib/libz.1.dylib
dyld[75288]: <8D9D7804-A8F3-3CF3-9F99-67463051A4D1> /usr/lib/libfakelink.dylib
dyld[75288]: <20933059-9E27-3834-B420-6A9C4FACB565> /usr/lib/libcompression.dylib
dyld[75288]: <60C90B3D-7A28-31A4-ACCF-705E5269FE77> /System/Library/Frameworks/CFNetwork.framework/Versions/A/CFNetwork
dyld[75288]: <FB7E6533-8177-3C9D-841C-6E784899ABE3> /System/Library/Frameworks/DiskArbitration.framework/Versions/A/DiskArbitration
dyld[75288]: <D2C4E20C-0B7E-3A93-A849-384EBB909B89> /usr/lib/libarchive.2.dylib
dyld[75288]: <3FD99EC3-B540-369A-A989-A44B40770968> /usr/lib/libDiagnosticMessagesClient.dylib
dyld[75288]: <50DE7E22-A040-3E0F-836E-BEF36B36EC01> /usr/lib/libicucore.A.dylib
```
I believe this library causes the `Could not load ICU data. UErrorCode: 2`, because it's trying to load something from `/usr/share/icu`.  The `__impureHostDeps` for the derivation are:
```
[ "/bin/sh" "/usr/lib/libSystem.B.dylib" "/usr/lib/system/libunc.dylib" "/dev/zero" "/dev/random" "/dev/urandom" "/bin/sh" ]
```
Adding `${darwin.ICU}/lib` to `DYLD_LIBRARY_PATH` forces it to load ICU from /nix/store, which is presumably able to find its data in the store as well:
```
dyld[653]: <D0BC2C11-DDA3-3838-BCE6-0F93949BCB33> /private/tmp/nix-build-foo.drv-0/dotnet-test-publish/.dotnet/host/fxr/6.0.29/libhostfxr.dylib
dyld[653]: <380FA845-7677-3BFE-AF03-621808AFDB75> /private/tmp/nix-build-foo.drv-0/dotnet-test-publish/.dotnet/shared/Microsoft.NETCore.App/6.0.29/libhostpolicy.dylib
dyld[653]: <575D9D76-C3D0-36CF-8BAF-653C0AB173A2> /private/tmp/nix-build-foo.drv-0/dotnet-test-publish/.dotnet/shared/Microsoft.NETCore.App/6.0.29/libcoreclr.dylib
dyld[653]: <1B93A4D2-DB73-3F3B-A726-C8EACC5128E0> /System/Library/Frameworks/Foundation.framework/Versions/C/Foundation
dyld[653]: <33908A83-098F-3437-973E-FB848C4F39DF> /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
dyld[653]: <12D0527E-1521-3A45-B16C-CB1B3AF39604> /System/Library/Frameworks/CoreServices.framework/Versions/A/CoreServices
dyld[653]: <E3032FF9-E461-36A1-90F1-C7EE260C0118> /System/Library/Frameworks/Security.framework/Versions/A/Security
dyld[653]: <AE7454CD-FDF4-3151-A0F8-67A64A331064> /System/Library/PrivateFrameworks/CoreAutoLayout.framework/Versions/A/CoreAutoLayout
dyld[653]: <7E12A3B1-3C5B-3E1E-A2C7-D0436242A012> /System/Library/Frameworks/SystemConfiguration.framework/Versions/A/SystemConfiguration
dyld[653]: <60C90B3D-7A28-31A4-ACCF-705E5269FE77> /System/Library/Frameworks/CFNetwork.framework/Versions/A/CFNetwork
dyld[653]: <FB7E6533-8177-3C9D-841C-6E784899ABE3> /System/Library/Frameworks/DiskArbitration.framework/Versions/A/DiskArbitration
dyld[653]: <D2C4E20C-0B7E-3A93-A849-384EBB909B89> /usr/lib/libarchive.2.dylib
dyld[653]: <1BFC8394-D172-30EC-B133-9E84A8085580> /nix/store/zczpamlzw965hp2lbgz4vwi4f5w27h72-ICU-66108/lib/libicucore.A.dylib
```
Something I don't understand is: where is e.g. `/usr/lib/libicucore.A.dylib` coming from?  The file doesn't seem to exist, or isn't visible to my user, and shouldn't be mapped into the sandbox.  I assume there's some sort of abstraction layer.  I've tried playing around with `DYLD_SHARED_*`, but without much luck.
