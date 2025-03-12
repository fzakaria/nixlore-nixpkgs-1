From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxruntime: buildInputs dep on onnxruntime
Date: Wed, 12 Mar 2025 13:23:03 +0000
Message-ID: <382903.rc1991494907@nixpkgs.nixlore.dev>
In-Reply-To: <382903.rc1989645783@nixpkgs.nixlore.dev>
References: <382903@nixpkgs.nixlore.dev> <382903.rc1989645783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382903#discussion_r1991494907
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix
> @@ -50,6 +50,13 @@ buildPythonPackage {
> [...]
>        onnxruntime.protobuf
> +
> +      # https://github.com/NixOS/nixpkgs/pull/357656 patches the onnx lib to ${pkgs.onnxruntime}/lib
> +      # but these files are copied into this package too. If the origional non-python onnxruntime
> +      # package is GC-ed, cuda support in this python package will break.
> +      # Two options, rebuild onnxruntime twice with the different paths hard-coded, or just hold a runtime
> +      # dependency between the two. Option 2, because onnxruntime takes forever to build with cuda support.
> +      onnxruntime

`nixpkgs.python3Packages.onnxruntime` loads libraries from `nixpkgs.onnxruntime`, as the `nixpkgs.onnxruntime` library is patched to dlopen from it's own store location. These libraries are copied directly from `nixpkgs.onnxruntime` through `nixpkgs.onnxruntime.dist` to be used directly as the source of `nixpkgs.python3Packages.onnxruntime`. Therefore this python package needs to depend on the non-python onnxruntime package so make sure dlopen finds libs when it looks in the store path for `nixpkgs.onnxruntime` (due to that dlopen patch).

This is a little dumb because those libraries also exist in `nixpkgs.python3Packages.onnxruntime`, but fixing that dlopen path patch would require either an ugly binary patch, or building `libonnxruntime` multiple times on a system that needs multiple of `nixpkgs.onnxruntime` and/or `nixpkgs.python3*Packages.onnxruntime`

Anyways this is merged and is already fixing my problem perfectly in unstable.
