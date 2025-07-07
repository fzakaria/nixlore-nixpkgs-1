From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmpi: cuda-aware MPI not working
Date: Mon, 07 Jul 2025 09:27:30 +0000
Message-ID: <423154.c3044162650@nixpkgs.nixlore.dev>
In-Reply-To: <423154@nixpkgs.nixlore.dev>
References: <423154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423154#issuecomment-3044162650
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some further digging and apparently openmpi itself is not MPI-aware in this context:

test.cc
```cpp
#include <mpi.h>
#include <cuda_runtime.h>
#include <iostream>

int main(int argc, char** argv) {
    MPI_Init(&argc, &argv);

    int rank, size;
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);
    MPI_Comm_size(MPI_COMM_WORLD, &size);

    const int count = 10;
    float* d_buf;
    cudaMalloc(&d_buf, count * sizeof(float));

    if (rank == 0) {
        float h_buf[count] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9};
        cudaMemcpy(d_buf, h_buf, count * sizeof(float), cudaMemcpyHostToDevice);
        MPI_Send(d_buf, count, MPI_FLOAT, 1, 0, MPI_COMM_WORLD);
    } else if (rank == 1) {
        MPI_Recv(d_buf, count, MPI_FLOAT, 0, 0, MPI_COMM_WORLD, MPI_STATUS_IGNORE);
        float h_buf[count];
        cudaMemcpy(h_buf, d_buf, count * sizeof(float), cudaMemcpyDeviceToHost);
        std::cout << "Rank 1 received: ";
        for (int i = 0; i < count; ++i) std::cout << h_buf[i] << " ";
        std::cout << std::endl;
    }

    cudaFree(d_buf);
    MPI_Finalize();
    return 0;
}
```
Use the same flake.nix as above. Compile and run with:
```sh
nix develop
mpicxx test.cc -o test_cuda_mpi   -I$CUDA_HOME/include   -L$CUDA_HOME/lib -lcudart
mpirun -np 2 ./test_cuda_mpi
```
Then I get a similar segmentation fault.
