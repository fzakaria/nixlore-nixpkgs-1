From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.*: use the same apple-sdk_13 for all subpackages
Date: Fri, 11 Apr 2025 21:22:26 +0000
Message-ID: <398010.c2798033230@nixpkgs.nixlore.dev>
In-Reply-To: <398010@nixpkgs.nixlore.dev>
References: <398010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398010#issuecomment-2798033230
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to future self. We may want to enforce the same version across all subpackages. This is already done for 12 here:

```
  gst_all_1 = recurseIntoAttrs (
    callPackage ../development/libraries/gstreamer {
      callPackage = newScope gst_all_1;
      stdenv = if stdenv.hostPlatform.isDarwin then overrideSDK stdenv "12.3" else stdenv;
      inherit (darwin.apple_sdk_12_3.frameworks)
        AudioToolbox
        AVFoundation
        Cocoa
        CoreFoundation
        CoreMedia
        CoreServices
        CoreVideo
        DiskArbitration
        Foundation
        IOKit
        MediaToolbox
        OpenGL
        Security
        SystemConfiguration
        VideoToolbox
        ;
      inherit (darwin.apple_sdk_12_3.libs) xpc;
    }
  );

```

(Which can also be cleaned up in the same vein.)
