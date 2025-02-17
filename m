From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.cffi: remove unnecessary Darwin patch (attempt 2)
Date: Mon, 17 Feb 2025 00:18:49 +0000
Message-ID: <382404.rc1957454020@nixpkgs.nixlore.dev>
In-Reply-To: <382404.patch.9f527b1e27c6@nixpkgs.nixlore.dev>
References: <382404@nixpkgs.nixlore.dev> <382404.patch.9f527b1e27c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382404#discussion_r1957454020
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libffi/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libffi/package.nix
> @@ -64,6 +66,9 @@ mkAppleDerivation (finalAttrs: {
>      # The Darwin SDK puts the headers in `include/ffi`. Add a symlink for compatibility.
>      ''
>        ln -s "$dev/include" "$dev/include/ffi"
> +      # Make sure Apple’s header with availability annotations is installed in place of the generated one.
> +      # Use `macCatalyst` instead of `iosmac` to avoid errors due to invalid availability annotations.
> +      substitute darwin/include/ffi.h "$dev/include/ffi.h" --replace-fail iosmac macCatalyst

By the way, is this an internal SDK difference or a bootstrap tools thing or what?
