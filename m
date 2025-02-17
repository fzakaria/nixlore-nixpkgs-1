From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.cffi: remove unnecessary Darwin patch (attempt 2)
Date: Mon, 17 Feb 2025 00:46:51 +0000
Message-ID: <382404.rc1957462445@nixpkgs.nixlore.dev>
In-Reply-To: <382404.rc1957454020@nixpkgs.nixlore.dev>
References: <382404@nixpkgs.nixlore.dev> <382404.rc1957454020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382404#discussion_r1957462445
X-GitHub-Login: reckenrode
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

The header that Apple ships uses `macCatalyst`, but the one in the source release uses `iosmac`. I assume they do some sort of post-processing when they build the SDK.
