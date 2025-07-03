From: "FireFragment" <FireFragment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama-cuda: works with only subset of GPU CUDA architectures supported by ollama, not documented anywhere
Date: Thu, 03 Jul 2025 19:44:17 +0000
Message-ID: <421775.c3033421493@nixpkgs.nixlore.dev>
In-Reply-To: <421775@nixpkgs.nixlore.dev>
References: <421775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421775#issuecomment-3033421493
X-GitHub-Login: FireFragment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sergei1152 It's likely the same problem I had. If you use latest nixpkgs, try replacing
```nix
package = pkgs-unstable.ollama;
```
with:
```nix
package = pkgs-unstable.ollama-cuda.overrideAttrs (final: prev: { preBuild = ''
    cmake -B build \
      -DCMAKE_SKIP_BUILD_RPATH=ON \
      -DCMAKE_BUILD_WITH_INSTALL_RPATH=ON \
      -DCMAKE_CUDA_ARCHITECTURES='61' \

    cmake --build build -j $NIX_BUILD_CORES
  '';
  }); 
```

The important part is `-DCMAKE_CUDA_ARCHITECTURES='61'` which tells ollama to build for compute capability 6.1 which is, according to [this table](https://github.com/ollama/ollama/blob/main/docs/gpu.md) compute capability of your GPU (gtx 1070ti). 

Please note that this is a temporary workaround and may break with newer nixpkgs if they change the `preBuild` script. I haven't found a better way to override the CUDA architectures than overriding the original `preBuild` script which is here: https://github.com/NixOS/nixpkgs/blob/8a509c1740d281c3009fa25dc353bd482161cbf7/pkgs/by-name/ol/ollama/package.nix#L191-L197
So when the script changes in nixpkgs, you have to also update it in your configuration.
