From: "mastoca" <mastoca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Tue, 12 Nov 2024 16:57:09 +0000
Message-ID: <354969.r2430194747@nixpkgs.nixlore.dev>
In-Reply-To: <354969@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#pullrequestreview-2430194747
X-GitHub-Login: mastoca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good for nvidia (tested with cuda 12)

EDIT: tested cuda 11 which worked but required **gcc11** so we may want to address that in the stdenv (see Details)
Details
```
ollama> /nix/store/55bz2bldxqdcjc8klxbrqpk138msgcg1-cuda_nvcc-11.8.89/include/crt/host_config.h:132:2: error: #error -- unsupported GNU version! gcc versions later than 11 are not supported! The nvcc flag '-allow-unsupported-compiler' can be used to override this version check; however, using an unsupported host compiler may cause compilation failure or incorrect run time execution. Use at your own risk.
ollama>   132 | #error -- unsupported GNU version! gcc versions later than 11 are not supported! The nvcc flag '-allow-unsupported-compiler' can be used to override this version check; however, using an unsupported host compiler may cause compilation failure or incorrect run time execution. Use at your own risk.
ollama>       |  ^~~~~
ollama> In file included from /nix/store/rc12n106vg7wqp6ga4kzzdvxy3mhziiy-cuda_cudart-11.8.89-dev/include/cuda_runtime.h:83,
```
EDIT: @kaleocheng  I forced cuda 11 by using cudaPackages_11  and got the gcc errors and a failed build...but it may just be my system...

Reviewed-by: mastoca <mastoca@users.noreply.github.com>
