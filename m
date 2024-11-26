From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gopass-jsonapi: 1.15.14 -> 1.15.15
Date: Tue, 26 Nov 2024 11:44:57 +0000
Message-ID: <358760.rc1858327365@nixpkgs.nixlore.dev>
In-Reply-To: <358760.rc1858118426@nixpkgs.nixlore.dev>
References: <358760@nixpkgs.nixlore.dev> <358760.rc1858118426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358760#discussion_r1858327365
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

I guess the issue is that it conditions it on `__ENVIRONMENT_MAC_OS_X_VERSION_MIN_REQUIRED__ > MAC_OS_VERSION_14_4`, and maybe the undefined `MAC_OS_VERSION_14_4` on our default SDK is defaulting to 0 or something? Anyway you can give it `apple-sdk_14` and omit any `darwinMinVersionHook`.
