From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mistral-rs: fix cuda support
Date: Tue, 25 Mar 2025 15:50:31 +0000
Message-ID: <343254.c2751731123@nixpkgs.nixlore.dev>
In-Reply-To: <343254@nixpkgs.nixlore.dev>
References: <343254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343254#issuecomment-2751731123
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
LD_DEBUG=libs LD_LIBRARY_PATH=/run/opengl-driver/lib ./result/bin/mistralrs-server -i plain -m meta-llama/Meta-Llama-3.1-8B-Instruct -a llama
```
gives
```
     81583:	calling init: /nix/store/x60iykzlpn1hwb55hyqp3rbbzpqm2hj1-cuda_cudart-12.8.90-lib/lib/libcudart.so.12
     81583:	
     81583:	
     81583:	initialize program: ./result/bin/mistralrs-server
     81583:	
     81583:	
     81583:	transferring control: ./result/bin/mistralrs-server
     81583:	
     81583:	find library=libcuda.so [0]; searching
     81583:	search path=/run/opengl-driver/lib		(LD_LIBRARY_PATH)
     81583:	 trying file=/run/opengl-driver/lib/libcuda.so
     81583:	
     81583:	
     81583:	calling init: /run/opengl-driver/lib/libcuda.so
     81583:	
Error: DriverError(CUDA_ERROR_UNKNOWN, "unknown error")
     81583:	
     81583:	calling fini:  [0]
     81583:	
     81583:	
     81583:	calling fini: /nix/store/x60iykzlpn1hwb55hyqp3rbbzpqm2hj1-cuda_cudart-12.8.90-lib/lib/libcudart.so.12 [0]
     81583:	
     81583:	
     81583:	calling fini: /nix/store/ik84lbv5jvjm1xxvdl8mhg52ry3xycvm-gcc-14-20241116-lib/lib/libstdc++.so.6 [0]
     81583:	
     81583:	
     81583:	calling fini: /nix/store/15qmvnshjw6gwwky040yh58029g872jn-oniguruma-6.9.10-lib/lib/libonig.so.5 [0]
     81583:	
     81583:	
     81583:	calling fini: /nix/store/ik84lbv5jvjm1xxvdl8mhg52ry3xycvm-gcc-14-20241116-lib/lib/libgcc_s.so.1 [0]
     81583:	
     81583:	
     81583:	calling fini: /run/opengl-driver/lib/libcuda.so [0]
     81583:	
     81583:	
     81583:	calling fini: /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/librt.so.1 [0]
     81583:	
     81583:	
     81583:	calling fini: /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libpthread.so.0 [0]
     81583:	
     81583:	
     81583:	calling fini: /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libdl.so.2 [0]
     81583:	
     81583:	
     81583:	calling fini: /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libm.so.6 [0]
     81583:	
     81583:	
     81583:	calling fini: /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6 [0]
     81583:	
     81583:	
     81583:	calling fini: /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/ld-linux-x86-64.so.2 [0]
     81583:	
```
