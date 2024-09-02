From: "mr-cheffy" <mr-cheffy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Mon, 02 Sep 2024 23:15:51 +0000
Message-ID: <327982.c2325372229@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2325372229
X-GitHub-Login: mr-cheffy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, im zen's creator. I just wanted to say that 



> ```nix
>     runHook preConfigure
> 
>     export MACH_BUILD_PYTHON_NATIVE_PACKAGE_SOURCE=system
>     export WASM_CC=${pkgsCross.wasi32.stdenv.cc}/bin/${pkgsCross.wasi32.stdenv.cc.targetPrefix}cc
>     export WASM_CXX=${pkgsCross.wasi32.stdenv.cc}/bin/${pkgsCross.wasi32.stdenv.cc.targetPrefix}c++
>     echo "${mozconfig}" > mozconfig
> 
>     runHook postConfigure
> ```

is not being applied because it's appending to `mozconfig` (that doesn't exist) and `surfer build` overrides. I suggest adding it to the `common/mozconfig` file... but again, I dont know anything about nix so I may be wrong
