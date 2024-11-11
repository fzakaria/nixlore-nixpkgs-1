From: "kaleocheng" <kaleocheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Mon, 11 Nov 2024 08:02:50 +0000
Message-ID: <354969.rc1836099284@nixpkgs.nixlore.dev>
In-Reply-To: <354969@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#discussion_r1836099284
X-GitHub-Login: kaleocheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/gpu-runner-targets.patch b/pkgs/by-name/ol/ollama/gpu-runner-targets.patch
> @@ -0,0 +1,26 @@
> [...]
> ++++ b/llama/Makefile
> +@@ -15,7 +15,7 @@ else ifeq ($(OS),linux)
> + 	HIP_LIB_DIR := $(shell ls -d $(HIP_PATH)/lib 2>/dev/null)
> + 	CUDA_PATH?=/usr/local/cuda
> + 	CUDA_11:=$(shell ls -d $(CUDA_PATH)-11 2>/dev/null)
> +-	CUDA_12:=$(shell ls -d $(CUDA_PATH)-12 2>/dev/null)
> ++	CUDA_12:=$(shell ls -d $(CUDA_PATH) 2>/dev/null)
> + endif

I've temporarily hardcoded it to CUDA 12 for verification purposes, and it works as expected. but I'm not sure of the best approach to support both CUDA 11 and 12. Any suggestions?
