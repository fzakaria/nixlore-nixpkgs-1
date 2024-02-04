From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: fix x86_64-darwin build
Date: Sun, 04 Feb 2024 16:48:39 +0000
Message-ID: <283514.rc1477368098@nixpkgs.nixlore.dev>
In-Reply-To: <283514.patch.1ac1e38a17f6@nixpkgs.nixlore.dev>
References: <283514@nixpkgs.nixlore.dev> <283514.patch.1ac1e38a17f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283514#discussion_r1477368098
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35572,7 +35572,8 @@ with pkgs;
>    };
>  
>    synergy = libsForQt5.callPackage ../applications/misc/synergy {
> -    inherit (darwin.apple_sdk.frameworks) ApplicationServices Carbon Cocoa CoreServices ScreenSaver;
> +    stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
> +    inherit (darwin.apple_sdk_11_0.frameworks) ApplicationServices Carbon Cocoa CoreServices ScreenSaver;

```suggestion
    inherit (darwin.apple_sdk_11_0.frameworks) ApplicationServices Carbon Cocoa CoreServices ScreenSaver UserNotifications;
```
