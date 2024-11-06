From: "i11010520" <i11010520@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift (now zig)
Date: Wed, 06 Nov 2024 06:48:25 +0000
Message-ID: <353261.c2458839391@nixpkgs.nixlore.dev>
In-Reply-To: <353261@nixpkgs.nixlore.dev>
References: <353261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353261#issuecomment-2458839391
X-GitHub-Login: i11010520
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
├───home-manager: github:nix-community/home-manager/2f607e07f3ac7e53541120536708e824acccfaa8?narHash=sha256-0kZL4m%2BbKBJUBQse0HanewWO0g8hDdCvBhudzxgehqc%3D (2024-11-05 20:18:50)
│   └───nixpkgs follows input 'nixpkgs'
├───nixpkgs: github:NixOS/nixpkgs/8c4dc69b9732f6bbe826b5fbb32184987520ff26?narHash=sha256-2S0HwIFRxYp%2BafuoFORcZA9TjryAf512GmE0MTf
EOPU%3D (2024-11-05 18:23:38)
```
after some updates, `swift` build pass, but `zig` failed:
```
❯ home-manager switch 
error: builder for '/nix/store/6pjsgwpc0s3mndk3fp96mkya2vbna9s2-zig-0.13.0.drv' failed with exit code 2;
       last 25 log lines:
       >     note: tried /nix/store/4s8z8il6zyq77ixy4b8kfzwsnz90vsrm-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX
11.3.sdk/usr/lib/system/libsystem_symptoms.dylib
       > error: unable to resolve dependency
       >     note: while resolving /nix/store/4s8z8il6zyq77ixy4b8kfzwsnz90vsrm-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/S
DKs/MacOSX11.3.sdk/usr/lib/system/libsystem_trace.dylib
       >     note: a dependency of /nix/store/4s8z8il6zyq77ixy4b8kfzwsnz90vsrm-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/S
DKs/MacOSX11.3.sdk/usr/lib/libSystem.tbd
       >     note: tried /nix/store/4s8z8il6zyq77ixy4b8kfzwsnz90vsrm-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX
11.3.sdk//nix/store/4s8z8il6zyq77ixy4b8kfzwsnz90vsrm-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk/usr/lib
/system/libsystem_trace.tbd
       >     note: tried /nix/store/4s8z8il6zyq77ixy4b8kfzwsnz90vsrm-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX
11.3.sdk//nix/store/4s8z8il6zyq77ixy4b8kfzwsnz90vsrm-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk/usr/lib
/system/libsystem_trace.dylib
       >     note: tried /nix/store/4s8z8il6zyq77ixy4b8kfzwsnz90vsrm-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX
11.3.sdk//nix/store/4s8z8il6zyq77ixy4b8kfzwsnz90vsrm-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk/usr/lib
/system/libsystem_trace
       >     note: tried /nix/store/4s8z8il6zyq77ixy4b8kfzwsnz90vsrm-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX
11.3.sdk/usr/lib/system/libsystem_trace.dylib
       > error: unable to resolve dependency
       >     note: while resolving /nix/store/4s8z8il6zyq77ixy4b8kfzwsnz90vsrm-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/S
DKs/MacOSX11.3.sdk/usr/lib/system/libunwind.dylib
       >     note: a dependency of /nix/store/4s8z8il6zyq77ixy4b8kfzwsnz90vsrm-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/S
DKs/MacOSX11.3.sdk/usr/lib/system/libunwind.dylib
       >     note: a dependency of /nix/store/4s8z8il6zyq77ixy4b8kfzwsnz90vsrm-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/S
DKs/MacOSX11.3.sdk/usr/lib/libSystem.tbd
```
