From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxruntime: buildInputs dep on onnxruntime
Date: Wed, 12 Mar 2025 00:07:56 +0000
Message-ID: <382903.rc1990328283@nixpkgs.nixlore.dev>
In-Reply-To: <382903.rc1989645783@nixpkgs.nixlore.dev>
References: <382903@nixpkgs.nixlore.dev> <382903.rc1989645783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382903#discussion_r1990328283
X-GitHub-Login: SomeoneSerge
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

I'm not sure what you mean by two builds, but the way you prevent garbage collection is you just reference the dependency from the output. E.g. that's what `propagatedBuildInputs`: `propagatedBuildInputs = [ onnxruntime.out ]` would write "${onnxruntime.out}" (the store path) to `"${!outputDev}/nix-support/propagatedBuildInputs`. Nix always deploys complete closures (under the reference relation). Usually it's enough to have references in the binaries (e.g. in ELF files' DT_RUNPATH fields) but sometimes we have to add them manually
