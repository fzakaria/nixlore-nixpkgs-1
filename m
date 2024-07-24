From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: fix darwin
Date: Wed, 24 Jul 2024 13:50:11 +0000
Message-ID: <329653.c2248003607@nixpkgs.nixlore.dev>
In-Reply-To: <329653@nixpkgs.nixlore.dev>
References: <329653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329653#issuecomment-2248003607
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode FYI, using `overrideSDK stdenv "12.3"` here had two issues (which is why this PR does not use it):

1. `ScreenCaptureKit` is not available as attribute on the unversioned SDK, so it can only be accessed through the versioned 12.3 SDK
2. The 12.3 SDK version of the IOKit framework currently fails to build:
  ```
>   /nix/store/izq09jq3hyh53y2ha8x3hn7bfhivz6w5-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/IOTypes.h:81:49: error: expected ';' after top level declarator
>   /nix/store/izq09jq3hyh53y2ha8x3hn7bfhivz6w5-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/OSMessageNotification.h:120:53: error: expected ';' after top level declarator
>   thread 'main' panicked at crates/media/build.rs:34:10:
>   unable to generate bindings: ClangDiagnostic("/nix/store/izq09jq3hyh53y2ha8x3hn7bfhivz6w5-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/IOTypes.h:81:49: error: expected ';' after top level declarator\n/nix/store/izq09jq3hyh53y2ha8x3hn7bfhivz6w5-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/OSMessageNotification.h:120:53: error: expected ';' after top level declarator\n")
  ```

Only picking ScreenCaptureKit and VideoToolbox (because of a missing symbol in the 11.0 version of VideoToolbox) from 12.3 worked fine though, so I left all other frameworks at the default SDK version.
