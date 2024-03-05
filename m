From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Tue, 05 Mar 2024 14:21:54 +0000
Message-ID: <288644.c1978885434@nixpkgs.nixlore.dev>
In-Reply-To: <288644@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-1978885434
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jcaesar great! I've added your changes and indeed the build finishes now. Not resulting in binaries is not an issue as ZLUDA on Linux is a library and you just need to add it to your [LD_LIBRARY_PATH](https://github.com/vosen/ZLUDA?tab=readme-ov-file#linux). e.g. you'd basically do `LD_LIBRARY_PATH="$PWD/result/lib:$LD_LIBRARY_PATH" binaryThatRequiresCudaHere`

That said, the result is not yet what's expected. Currently:
```
> ls result/lib/
libcublas.so  libcufft.so     libnccl.so    libnvml.so
libcudnn.so   libcusparse.so  libnvcuda.so  libzluda_dump.so
```
and when trying to run it:
```
> LD_LIBRARY_PATH="$PWD/result/lib:$LD_LIBRARY_PATH" /nix/store/6nx3cp9h0pkjvyg2rh4cnrpn7yp7inr7-cuda_demo_suite-12.2.140/demo_suite/vectorAdd 
[Vector addition of 50000 elements]
Failed to allocate device vector A (error code CUDA driver version is insufficient for CUDA runtime version)!
```


while manually building it outside nixpkgs resulted in:

```
> ls ../zluda/target/release/
build         libcublas.so.10  libcudnn.so.8      libnccl.d          libnvml.d
deps          libcublas.so.11  libcufft.d         libnccl.so         libnvml.so
dump          libcuda.so       libcufft.so        libnccl.so.2       libzluda_dump.d
examples      libcuda.so.1     libcufft.so.10     libnvcuda.d        libzluda_dump.so
incremental   libcudnn.d       libcusparse.d      libnvcuda.so
libcublas.d   libcudnn.so      libcusparse.so     libnvidia-ml.so
libcublas.so  libcudnn.so.7    libcusparse.so.11  libnvidia-ml.so.1
```
and running it:
```
> LD_LIBRARY_PATH="$PWD/../zluda/target/release:$LD_LIBRARY_PATH" /nix/store/6nx3cp9h0pkjvyg2rh4cnrpn7yp7inr7-cuda_demo_suite-12.2.140/demo_suite/vectorAdd 
[Vector addition of 50000 elements]
Copy input data from the host memory to the CUDA device
CUDA kernel launch with 196 blocks of 256 threads
Copy output data from the CUDA device to the host memory
Test PASSED
Done
```
