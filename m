From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screen-pipe: init at 0.1.48
Date: Sat, 03 Aug 2024 21:28:20 +0000
Message-ID: <332076.rc1702913260@nixpkgs.nixlore.dev>
In-Reply-To: <332076.patch.0942fb510517@nixpkgs.nixlore.dev>
References: <332076@nixpkgs.nixlore.dev> <332076.patch.0942fb510517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332076#discussion_r1702913260
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/screen-pipe/package.nix b/pkgs/by-name/sc/screen-pipe/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +      darwin.apple_sdk_12_3.frameworks.CoreMedia
> +      darwin.apple_sdk_12_3.frameworks.IOKit
> +      darwin.apple_sdk_12_3.frameworks.Metal
> +      darwin.apple_sdk_12_3.frameworks.MetalPerformanceShaders
> +      darwin.apple_sdk_12_3.frameworks.Security
> +      darwin.apple_sdk_12_3.frameworks.ScreenCaptureKit
> +      darwin.apple_sdk_12_3.frameworks.SystemConfiguration
> +    ]

Using `with` here would improve readability and maintainability of the darwin `buildInputs`:
```suggestion
    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk_12_3.frameworks; [
      CoreAudio
      AudioUnit
      CoreFoundation
      CoreGraphics
      CoreMedia
      IOKit
      Metal
      MetalPerformanceShaders
      Security
      ScreenCaptureKit
      SystemConfiguration
    ])
```
