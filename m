From: "danilevy1212" <danilevy1212@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine won't work with Cuda
Date: Wed, 30 Oct 2024 23:05:20 +0000
Message-ID: <305891.c2448635163@nixpkgs.nixlore.dev>
In-Reply-To: <305891@nixpkgs.nixlore.dev>
References: <305891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305891#issuecomment-2448635163
X-GitHub-Login: danilevy1212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > cudart_static
> 
> Might as well let it use the static library. If you just pass `(lib.getDev cuda_cudart)` to `buildInputs` it'll propagate `cuda_cudart.static`; with `.dev` you won't have to list all other outputs explicitly; unless sunshine overrides some flags in a way that breaks FindCUDAToolkit.cmake or enable_language(CUDA) this should just work. If it doesn't, you could just add `-L${lib.getStatic cuda_cudart}/lib`
> 
> Instead of `${cudatoolkit}/bin/nvcc` best to use `(lib.getExe cuda_nvcc)`
> 
> > "-DCMAKE_CUDA_FLAGS=-cudart=shared
> 
> I suppose these are nvcc flags. Does it make a difference if you use `--cudart` over `-cudart`?
> 
> > cudadevrt
> 
> `${lib.getStatic cuda_cudart}/lib/libcudadevrt.a`
> 
> P.S. Nice work!

Omg! It worked, TY soo much @SomeoneSerge ! This was so difficult for me to make heads or tails of.

For future reference for other people frustrated by this issue, this is what I am running now:

```
  # Game-streaming
  services.sunshine = {
    enable = true;
    # Enable nvenc support
    package = with pkgs;
      (pkgs.sunshine.override {
        cudaSupport = true;
        cudaPackages = cudaPackages;
      })
      .overrideAttrs (old: {
        nativeBuildInputs =
          old.nativeBuildInputs
          ++ [
            cudaPackages.cuda_nvcc
            (lib.getDev cudaPackages.cuda_cudart)
          ];
        cmakeFlags =
          old.cmakeFlags
          ++ [
            "-DCMAKE_CUDA_COMPILER=${(lib.getExe cudaPackages.cuda_nvcc)}"
          ];
      });
    openFirewall = true;
    capSysAdmin = true;
  };
```

Works perfectly! 4K at locked 60 FPS with almost no latency and 1440p at 100+fps.

Not sure how we could upstream this, but definitely there should be a clean way to do it, at least this can help make that happen.
