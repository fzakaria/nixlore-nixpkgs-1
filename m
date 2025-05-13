From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.autoAddCudaCompatRunpath: badPlatforms broken
Date: Tue, 13 May 2025 05:33:47 +0000
Message-ID: <405031.c2875098551@nixpkgs.nixlore.dev>
In-Reply-To: <405031@nixpkgs.nixlore.dev>
References: <405031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405031#issuecomment-2875098551
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that direct evaluation of an attribute fails now as it's not guarded by a platform check:

```
$ nix eval --impure --expr 'with import ./. {}; cudaPackages_11_0.autoAddCudaCompatRunpath.libcudaPath'

evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
error:
       … while evaluating the attribute 'autoAddCudaCompatRunpath.libcudaPath'
         at /tmp/nixpkgs/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix:16:5:
           15|   substitutions = {
           16|     libcudaPath = "${cuda_compat}/compat";
             |     ^
           17|   };

       … while evaluating a path segment
         at /tmp/nixpkgs/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix:16:20:
           15|   substitutions = {
           16|     libcudaPath = "${cuda_compat}/compat";
             |                    ^
           17|   };

       error: cannot coerce null to a string: null
```
