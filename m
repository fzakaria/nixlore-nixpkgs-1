From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {ares,bsnes-hd,higan}: update
Date: Sun, 03 Nov 2024 03:33:04 +0000
Message-ID: <353102.rc1826895968@nixpkgs.nixlore.dev>
In-Reply-To: <353102@nixpkgs.nixlore.dev>
References: <353102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353102#discussion_r1826895968
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/bsnes/higan/default.nix b/pkgs/applications/emulators/bsnes/higan/default.nix
> @@ -52,12 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [
> -    Carbon
> -    Cocoa
> -    OpenAL
> -    OpenGL
> -  ]);
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    apple-sdk

This does nothing. `apple-sdk` is already present in the standard environment. It’s where the libc comes from.
