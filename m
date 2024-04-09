From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: make getOutput work again
Date: Tue, 09 Apr 2024 14:36:44 +0000
Message-ID: <301180.c2045344079@nixpkgs.nixlore.dev>
In-Reply-To: <301180@nixpkgs.nixlore.dev>
References: <301180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301180#issuecomment-2045344079
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> { inherit (pkgs.lib.last pkgs.cudaPackages.nccl.nativeBuildInputs) outputSpecified outputName pname; }
{ outputName = "dev"; outputSpecified = true; pname = "cuda_nvcc"; }
nix-repl> { inherit (pkgs.lib.last pkgs.magma.nativeBuildInputs) outputSpecified outputName pname; }
{ outputName = "dev"; outputSpecified = true; pname = "cuda_nvcc"; }
```

Something - maybe mkDerivation, maybe the splicing mechanism - replaces `cuda_nvcc` in `nativeBuildInputs` with `getDev cuda_nvcc`. I'd say the obvious thing is to add "`${!outputBin}`" to `${!outputDev}/nix-support/propagated-build-inputs`.

This is the same as removing `propagatedBuildOutputs = false`. I suppose we'll run into cyclic references when we do?
