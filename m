From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: enable darwin builds; also some of its derivatives (thunderbird, librewolf, floorp)
Date: Sat, 26 Oct 2024 14:06:21 +0000
Message-ID: <350384.rc1817857729@nixpkgs.nixlore.dev>
In-Reply-To: <350384.patch.cd813611a445@nixpkgs.nixlore.dev>
References: <350384@nixpkgs.nixlore.dev> <350384.patch.cd813611a445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350384#discussion_r1817857729
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -258,11 +265,16 @@ buildStdenv.mkDerivation {
>    postPatch = ''
>      rm -rf obj-x86_64-pc-linux-gnu
>      patchShebangs mach build
> +  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    # build system doesn't honor BINDGEN_EXTRA_CLANG_ARGS at all; enforce access to SDK
> +    substituteInPlace config/makefiles/rust.mk --replace-fail \
> +      'export BINDGEN_EXTRA_CLANG_ARGS:=$(filter --target=%,$(BINDGEN_SYSTEM_FLAGS))' \
> +      'export BINDGEN_EXTRA_CLANG_ARGS:=$(filter --target=%,$(BINDGEN_SYSTEM_FLAGS)) -F${apple-sdk_14.sdkroot}/System/Library/Frameworks'

This will be unnecessary after the next `staging` cycle thanks to https://github.com/NixOS/nixpkgs/pull/349555.
