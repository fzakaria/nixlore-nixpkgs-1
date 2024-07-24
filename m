From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: fix darwin
Date: Wed, 24 Jul 2024 14:09:07 +0000
Message-ID: <329653.c2248070153@nixpkgs.nixlore.dev>
In-Reply-To: <329653@nixpkgs.nixlore.dev>
References: <329653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329653#issuecomment-2248070153
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. `ScreenCaptureKit` is not available as attribute on the unversioned SDK, so it can only be accessed through the versioned 12.3 SDK

Unfortunately, this is a limitation of the way the SDKs are built. Adding libs.simd was easy, but adding all the different frameworks would be more work. The workaround (as you found) is to use the versioned reference.

Longer term, the SDK work I am doing (targeting 24.11) will eliminate individual frameworks. The stdenv will have an `SDKROOT` (plus appropriate variants for cross targets) pointing to the SDK. SDK mismatches will be a thing of the past.

> 2. The 12.3 SDK version of the IOKit framework currently fails to build:
>
>   ```
> 
> >   /nix/store/izq09jq3hyh53y2ha8x3hn7bfhivz6w5-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/IOTypes.h:81:49: error: expected ';' after top level declarator
> 
> >   /nix/store/izq09jq3hyh53y2ha8x3hn7bfhivz6w5-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/OSMessageNotification.h:120:53: error: expected ';' after top level declarator
> 
> >   thread 'main' panicked at crates/media/build.rs:34:10:
> 
> >   unable to generate bindings: ClangDiagnostic("/nix/store/izq09jq3hyh53y2ha8x3hn7bfhivz6w5-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/IOTypes.h:81:49: error: expected ';' after top level declarator\n/nix/store/izq09jq3hyh53y2ha8x3hn7bfhivz6w5-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/OSMessageNotification.h:120:53: error: expected ';' after top level declarator\n")

Overriding the SDK with Rust is difficult because of the way `rustPlatform` is defined. It captures a bunch of different references in the top-level `rust`, which are used in the setup hooks in `rustPlatform`. `overrideSDK` is blind to hooks that capture dependencies, so it can’t override the Libsystem used by their clangs.

However, a few questions: Is this x86_64-darwin? If so, can you try staging-next? The ld64 update introduces a replacement set of availability headers in the 10.12 SDK that should be more compatible when mixed. Are you able to confirm which clang/Libsystem is being used in the failed invocation (`<path to>/clang -v -E -`)?


> Only picking ScreenCaptureKit and VideoToolbox (because of a missing symbol in the 11.0 version of VideoToolbox) from 12.3 worked fine though, so I left all other frameworks at the default SDK version.

That seems fine. Ideally, that wouldn’t be necessary. You should be able to declare the SDK you need, and everything in your build will use it. I have a PoC that does that, but it’s still very early. It doesn’t even build a simple derivation yet.
