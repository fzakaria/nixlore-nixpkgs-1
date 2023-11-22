From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsys-ui not seeing opengl
Date: Wed, 22 Nov 2023 15:19:52 +0000
Message-ID: <269215.c1822972945@nixpkgs.nixlore.dev>
In-Reply-To: <269215@nixpkgs.nixlore.dev>
References: <269215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269215#issuecomment-1822972945
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @NixOS/cuda-maintainers 

I also now see that `cudaPackages.nsight_systems` is broken because we need to patch out this bull:

```bash
CUDA_INSTALL_DIR=$(cd "$DIR/.." && pwd)
try_exec "$CUDA_INSTALL_DIR"/nsight-systems-#VERSION_RSPLIT#/host-linux-x64/nsys-ui "$@"
try_exec /opt/nvidia/nsight-systems/#VERSION_RSPLIT#/host-linux-x64/nsys-ui "$@"

die "Error: Nsight Systems #VERSION_RSPLIT# hasn't been installed with CUDA Toolkit #CUDA_MAJOR#.#CUDA_MINOR#"
```

P.S. The usual reminder that the usage of `cudaPackages.cudatoolkit` is discouraged, in this case in favour of the smaller `cudaPackages.nsight_systems`
