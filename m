From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gopass-jsonapi: 1.15.14 -> 1.15.15
Date: Tue, 26 Nov 2024 10:25:37 +0000
Message-ID: <358760.rc1858214408@nixpkgs.nixlore.dev>
In-Reply-To: <358760.rc1858118426@nixpkgs.nixlore.dev>
References: <358760@nixpkgs.nixlore.dev> <358760.rc1858118426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358760#discussion_r1858214408
X-GitHub-Login: emilazy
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

The `stdenv` platform notes documentation has recommendations. But do you need anything at all here? It seems like [the relevant file](https://github.com/kbinani/screenshot/blob/a8a2c5d0e191befae771c57c09d0ee1a98a2b282/darwin.go) conditions on the minimum macOS version being targeted (somewhat incorrectly), so you should be able to just use the default and `< ScreenCaptureKit/ScreenCaptureKit.h>` won’t be included.
