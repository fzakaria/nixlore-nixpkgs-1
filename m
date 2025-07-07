From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmpi: cuda-aware MPI not working
Date: Mon, 07 Jul 2025 11:01:55 +0000
Message-ID: <423154.c3044511417@nixpkgs.nixlore.dev>
In-Reply-To: <423154@nixpkgs.nixlore.dev>
References: <423154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423154#issuecomment-3044511417
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have never used openmpi with cuda support my self, (TBH I never used openmpi directly either), but perhaps I'd be able to help nonetheless.

I can confirm that when `openmpi` is built with `cudaSupport` enabled (I manually edited the expression for testing), and with the NixOS settings written below, and the `ompi_info` commands of the OP give the same outputs.

```nix
              hardware.graphics = {
                enable = true;
              };
              services.xserver.videoDrivers = [
                "nvidia"
              ];
              hardware.nvidia = {
                open = true;
              };
```

Here are suspicious lines from the openmpi build log:

```
--- MCA component accelerator:cuda (m4 configuration macro)
checking for MCA component accelerator:cuda compile mode... dso
checking if --with-cuda is set... found (/nix/store/ikxmilaw7jaqa6fl9nnw8zqnq19h8z26-cuda_cudart-12.8.90-dev/include/cuda.h)
checking for cuda pkg-config name... /nix/store/ikxmilaw7jaqa6fl9nnw8zqnq19h8z26-cuda_cudart-12.8.90-dev/lib/pkgconfig/cuda.pc
checking if cuda pkg-config module exists... no
checking for cuda header at /nix/store/ikxmilaw7jaqa6fl9nnw8zqnq19h8z26-cuda_cudart-12.8.90-dev/include... found
checking for cuda library (cuda) in /nix/store/ikxmilaw7jaqa6fl9nnw8zqnq19h8z26-cuda_cudart-12.8.90-dev... not found
checking whether CU_MEM_LOCATION_TYPE_HOST_NUMA is declared... yes
checking if have cuda support... no
checking if MCA component accelerator:cuda can compile... no
```

And:

```
--- MCA component btl:smcuda (m4 configuration macro)
checking for MCA component btl:smcuda compile mode... dso
checking if --with-cuda is set... found (/nix/store/ikxmilaw7jaqa6fl9nnw8zqnq19h8z26-cuda_cudart-12.8.90-dev/include/cuda.h)
checking for cuda pkg-config name... (cached) /nix/store/ikxmilaw7jaqa6fl9nnw8zqnq19h8z26-cuda_cudart-12.8.90-dev/lib/pkgconfig/cuda.pc
checking if cuda pkg-config module exists... (cached) no
checking for cuda header at /nix/store/ikxmilaw7jaqa6fl9nnw8zqnq19h8z26-cuda_cudart-12.8.90-dev/include... found
checking for cuda library (cuda) in /nix/store/ikxmilaw7jaqa6fl9nnw8zqnq19h8z26-cuda_cudart-12.8.90-dev... not found
checking whether CU_MEM_LOCATION_TYPE_HOST_NUMA is declared... (cached) yes
checking if have cuda support... no
checking if MCA component btl:smcuda can compile... no
```

```
--- MCA component rcache:gpusm (m4 configuration macro)
checking for MCA component rcache:gpusm compile mode... dso
checking if --with-cuda is set... found (/nix/store/ikxmilaw7jaqa6fl9nnw8zqnq19h8z26-cuda_cudart-12.8.90-dev/include/cuda.h)
checking for cuda pkg-config name... (cached) /nix/store/ikxmilaw7jaqa6fl9nnw8zqnq19h8z26-cuda_cudart-12.8.90-dev/lib/pkgconfig/cuda.pc
checking if cuda pkg-config module exists... (cached) no
checking for cuda header at /nix/store/ikxmilaw7jaqa6fl9nnw8zqnq19h8z26-cuda_cudart-12.8.90-dev/include... found
checking for cuda library (cuda) in /nix/store/ikxmilaw7jaqa6fl9nnw8zqnq19h8z26-cuda_cudart-12.8.90-dev... not found
checking whether CU_MEM_LOCATION_TYPE_HOST_NUMA is declared... (cached) yes
checking if have cuda support... no
checking if MCA component rcache:gpusm can compile... no

--- MCA component rcache:rgpusm (m4 configuration macro)
checking for MCA component rcache:rgpusm compile mode... dso
checking if --with-cuda is set... found (/nix/store/ikxmilaw7jaqa6fl9nnw8zqnq19h8z26-cuda_cudart-12.8.90-dev/include/cuda.h)
checking for cuda pkg-config name... (cached) /nix/store/ikxmilaw7jaqa6fl9nnw8zqnq19h8z26-cuda_cudart-12.8.90-dev/lib/pkgconfig/cuda.pc
checking if cuda pkg-config module exists... (cached) no
checking for cuda header at /nix/store/ikxmilaw7jaqa6fl9nnw8zqnq19h8z26-cuda_cudart-12.8.90-dev/include... found
checking for cuda library (cuda) in /nix/store/ikxmilaw7jaqa6fl9nnw8zqnq19h8z26-cuda_cudart-12.8.90-dev... not found
checking whether CU_MEM_LOCATION_TYPE_HOST_NUMA is declared... (cached) yes
checking if have cuda support... no
checking if MCA component rcache:rgpusm can compile... no
```

However:

```
--- MPI Extension cuda
checking if MPI Extension cuda can compile... yes
checking if MPI Extension cuda has C bindings... yes (required)
checking if MPI Extension cuda has mpif.h bindings... no
checking if MPI Extension cuda has "use mpi" bindings... no
checking if MPI Extension cuda has "use mpi_f08" bindings... no
```

And right before the `configurePhase` finishes:

```
Accelerators
-----------------------
CUDA support: no
ROCm support: no
```

All of these unfortunately don't trigger a failure in `configurePhase` - maybe intentionally.
