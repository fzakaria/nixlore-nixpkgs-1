From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocprofv2: aqlprofile API table load failed
Date: Sun, 22 Oct 2023 09:24:25 +0000
Message-ID: <262615.c1774043231@nixpkgs.nixlore.dev>
In-Reply-To: <262615@nixpkgs.nixlore.dev>
References: <262615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262615#issuecomment-1774043231
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right. Could you tell me your test environment and the source of the hip executable (or just some stub) so I can replicate this? I've never actually used rocprofiler.

You can try this, it just prints 10 numbers, it can be compiled with hipcc without any flag. I am using a radeon rx6600m(gfx1032).
```cuda
#include <hip/amd_detail/amd_hip_runtime.h>
#include <stdio.h>

__global__ void gene(int *array) {
  int tid = hipBlockDim_x * hipBlockIdx_x + hipThreadIdx_x;
  array[tid] = tid;
}

int main() {
  int device;
  hipDeviceProp_t prop;
  hipGetDevice(&device);
  hipGetDeviceProperties(&prop, device);
  printf("DEVICE: %s\n", prop.name);
  int thread_per_block = prop.maxThreadsPerBlock;
  printf("Max thread per block: %d\n", thread_per_block);

  int n_elem = 10;
  int *d_array, *h_array;

  int array_size = n_elem * sizeof(int);

  hipMalloc(&d_array, array_size);

  int numblocks = (n_elem + thread_per_block - 1) / thread_per_block;

  gene<<<numblocks, thread_per_block>>>(d_array);

  hipDeviceSynchronize();
  hipHostMalloc(&h_array, array_size);
  hipMemcpy(h_array, d_array, array_size, hipMemcpyDeviceToHost);
  hipDeviceSynchronize();

  for (int i = 0; i < n_elem; i++) {
    printf("%d\n", h_array[i]);
  }

  hipFree(d_array);
  hipFree(h_array);

  return 0;
}
```
