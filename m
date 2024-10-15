From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnx: fix build failure
Date: Tue, 15 Oct 2024 21:46:52 +0000
Message-ID: <348873.rc1802055592@nixpkgs.nixlore.dev>
In-Reply-To: <348873.patch.7487fcbaefab@nixpkgs.nixlore.dev>
References: <348873@nixpkgs.nixlore.dev> <348873.patch.7487fcbaefab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348873#discussion_r1802055592
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
> @@ -39,6 +39,7 @@ buildPythonPackage rec {
>  
>    build-system = [
>      cmake
> +    protobuf_21
>      pybind11

As it isn't a Python package, `protobuf_21` should be in `nativeBuildInputs` instead.
Also, this list should follow https://github.com/onnx/onnx/blob/v1.16.2/pyproject.toml#L4 or you should open an upstream issue to fix their `pyproject.toml`.
```suggestion
    cmake
    protobuf
    setuptools
```
And please use `pyproject = true`.
