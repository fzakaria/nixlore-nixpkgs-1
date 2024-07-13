From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.bolt: init at 19.0.0-unstable-2024-07-08
Date: Sat, 13 Jul 2024 09:08:00 +0000
Message-ID: <326240.rc1676792443@nixpkgs.nixlore.dev>
In-Reply-To: <326240.patch.e45b1fc9b535@nixpkgs.nixlore.dev>
References: <326240@nixpkgs.nixlore.dev> <326240.patch.e45b1fc9b535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326240#discussion_r1676792443
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/bolt/default.nix b/pkgs/development/compilers/llvm/common/bolt/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  postPatch = ''
> +    cd bolt
> +  '';
> +
> +  outputs = [
> +    "out"
> +    "lib"

I see only `.a` archive files in the lib directory. I think these should live in the `dev` output rather than the `lib` output, otherwise they end up being depended on by the `bin` (in this case `out`) output via $out/nix-support/propagated-build-inputs even though they're not needed.

There would be some care needed however to keep the libbolt_rt*.a in the same tree as bolt so it can find them.

This is handled in multiple-outputs.sh:

https://github.com/NixOS/nixpkgs/blob/1db1e3c46750e53fa3649bcd2893a248fe6de292/pkgs/build-support/setup-hooks/multiple-outputs.sh#L183

Here's what I currently see, and propagated-build-inputs contains `/nix/store/7d04yb047wzmyr832slq50l2k7y7rn46-bolt-19.0.0-unstable-2024-07-08-lib`.

```
/nix/store/7d04yb047wzmyr832slq50l2k7y7rn46-bolt-19.0.0-unstable-2024-07-08-lib
└── lib
    ├── libLLVMBOLTCore.a
    ├── libLLVMBOLTPasses.a
    ├── libLLVMBOLTProfile.a
    ├── libLLVMBOLTRewrite.a
    ├── libLLVMBOLTRuntimeLibs.a
    ├── libLLVMBOLTTargetAArch64.a
    ├── libLLVMBOLTTargetRISCV.a
    ├── libLLVMBOLTTargetX86.a
    └── libLLVMBOLTUtils.a
/nix/store/4l8sg5jq9vjnf112n910k46m5dr19i62-bolt-19.0.0-unstable-2024-07-08
├── bin
│   ├── llvm-bolt
│   ├── llvm-boltdiff
│   ├── llvm-bolt-heatmap
│   ├── merge-fdata
│   └── perf2bolt
├── lib
│   ├── libbolt_rt_hugify.a
│   └── libbolt_rt_instr.a
└── nix-support
    └── propagated-build-inputs
```
