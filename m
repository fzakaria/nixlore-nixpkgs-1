From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gopass-jsonapi: 1.15.14 -> 1.15.15
Date: Tue, 26 Nov 2024 11:23:54 +0000
Message-ID: <358760.rc1858299770@nixpkgs.nixlore.dev>
In-Reply-To: <358760.rc1858118426@nixpkgs.nixlore.dev>
References: <358760@nixpkgs.nixlore.dev> <358760.rc1858118426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358760#discussion_r1858299770
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopass-jsonapi/package.nix b/pkgs/by-name/go/gopass-jsonapi/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  nativeBuildInputs = [
> +    installShellFiles
> +    makeWrapper
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +    # For ScreenCaptureKit.h
> +    apple-sdk_15

@emilazy Initially I didn't try to add anything Darwin specific, but I got build errors saying:
```
# github.com/kbinani/screenshot
vendor/github.com/kbinani/screenshot/darwin.go:9:10: fatal error: 'ScreenCaptureKit/ScreenCaptureKit.h' file not found
#include <ScreenCaptureKit/ScreenCaptureKit.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
```
How do you explain this?
