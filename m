From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: add libs to wrapper's LD_LIBRARY_PATH to fix `ollama-cuda`
Date: Wed, 18 Sep 2024 01:40:48 +0000
Message-ID: <342685.c2357317412@nixpkgs.nixlore.dev>
In-Reply-To: <342685@nixpkgs.nixlore.dev>
References: <342685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342685#issuecomment-2357317412
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get these "unable to locate gpu dependency libraries" messages in the log, but CUDA is definitely working:
```
level=INFO source=payload.go:30 msg="extracting embedded files" dir=/tmp/ollama1553979802/runners
level=INFO source=payload.go:44 msg="Dynamic LLM libraries [cpu cpu_avx cpu_avx2 cuda_v12]"
level=INFO source=gpu.go:200 msg="looking for compatible GPUs"
level=WARN source=gpu.go:669 msg="unable to locate gpu dependency libraries"
level=WARN source=gpu.go:669 msg="unable to locate gpu dependency libraries"
level=INFO source=types.go:107 msg="inference compute" id=GPU-XXX library=cuda variant=v12 compute=6.1 driver=12.6 name="Quadro P5000" total="15.9 GiB" available="15.8 GiB"
level=INFO source=types.go:107 msg="inference compute" id=GPU-YYY library=cuda variant=v12 compute=6.1 driver=12.6 name="Quadro P5000" total="15.9 GiB" available="15.8 GiB"
```
