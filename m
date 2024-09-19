From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: add libs to wrapper's LD_LIBRARY_PATH to fix `ollama-cuda`
Date: Thu, 19 Sep 2024 03:09:29 +0000
Message-ID: <342685.c2359887325@nixpkgs.nixlore.dev>
In-Reply-To: <342685@nixpkgs.nixlore.dev>
References: <342685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342685#issuecomment-2359887325
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This failed to build for me on x86_64-linux

```
       > + for lib in ${CUDA_LIB_DIR}/libcudart.so* ${CUDA_LIB_DIR}/libcublas.so* ${CUDA_LIB_DIR}/libcublasLt.so*
       > + cp -a '/nix/store/h637arnlnag4mqk6c9w5da6k17qmirjn-cuda-merged/lib/libcudart.so*' ../../dist/linux-amd64//lib/ollama
       > cp: cannot stat '/nix/store/h637arnlnag4mqk6c9w5da6k17qmirjn-cuda-merged/lib/libcudart.so*': No such file or directory
       > llm/generate/generate_linux.go:3: running "bash": exit status 1
       For full logs, run 'nix log /nix/store/5xqxv36knfqv55rcsfrgn74vk2zsdzyl-ollama-0.3.10.drv'.
```
