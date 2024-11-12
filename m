From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplemoji: init at 0.2.0
Date: Tue, 12 Nov 2024 14:20:45 +0000
Message-ID: <320146.rc1838188335@nixpkgs.nixlore.dev>
In-Reply-To: <320146.patch.6ef5c4af0d4b@nixpkgs.nixlore.dev>
References: <320146@nixpkgs.nixlore.dev> <320146.patch.6ef5c4af0d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320146#discussion_r1838188335
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplemoji/package.nix b/pkgs/by-name/si/simplemoji/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.AppKit
> +      darwin.apple_sdk.frameworks.CoreFoundation
> +      darwin.apple_sdk.frameworks.CoreGraphics
> +      darwin.apple_sdk.frameworks.Foundation
> +      darwin.apple_sdk.frameworks.OpenGL
> +    ]
> +    ++ lib.optionals stdenv.isLinux [

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isLinux [
```
