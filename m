From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmpi: cuda-aware MPI not working
Date: Mon, 07 Jul 2025 09:33:57 +0000
Message-ID: <423154.c3044182060@nixpkgs.nixlore.dev>
In-Reply-To: <423154@nixpkgs.nixlore.dev>
References: <423154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423154#issuecomment-3044182060
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the openmpi documentation (https://docs.open-mpi.org/en/v5.0.x/tuning-apps/networking/cuda.html#how-do-i-verify-that-open-mpi-has-been-built-with-cuda-support) it describes, how to test for cuda support:

```sh
$ ompi_info | grep "MPI extensions"
          MPI extensions: affinity, cuda, ftmpi, rocm, shortfloat
$ ompi_info --parsable --all | grep mpi_built_with_cuda_support:value
mca:mpi:base:param:mpi_built_with_cuda_support:value:false
```

I do not know what to make off the fact that cuda is listed as extension but still MPI does not seem to be compiled with MPI support.
