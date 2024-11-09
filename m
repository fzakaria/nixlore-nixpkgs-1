From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch.tests: MPS tests for darwin
Date: Sat, 09 Nov 2024 03:26:55 +0000
Message-ID: <351782.rc1835235508@nixpkgs.nixlore.dev>
In-Reply-To: <351782@nixpkgs.nixlore.dev>
References: <351782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351782#discussion_r1835235508
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/mk-darwin-check.nix b/pkgs/development/python-modules/torch/mk-darwin-check.nix
> @@ -0,0 +1,38 @@
> +{
> +  cudaPackages,
> +  libraries,
> +  pythonPackages,
> +}:
> +(cudaPackages.writeGpuTestPython.override { python3Packages = pythonPackages; })

This doesn't need `writeGpuTestPython` then (it adds a `gpuCheck` attribute with `requiredSystemFeatures` set to access CUDA in the sandbox).

FWIW you make this a simple
```
runCommand "test-torch-mps" { nativeBuildInputs = [ (python.withPackages ...) ]; } ''
  python << \EOF
  import torch
  ...
  EOF
''
```
This maybe has the undesired side-effect that getting a script to run outside the sandbox would take an extra step, but also I don't think anyone would actually need that...
