From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ollama: oneapi version support?
Date: Wed, 17 Jul 2024 19:13:56 +0000
Message-ID: <327999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327999
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see `ollama` has a `cuda` and `rocm` version. Ollama [appears to support](https://github.com/ollama/ollama/blob/v0.2.5/gpu/gpu.go#L633) a `oneapi` version now. From some tests it appears this would require access to a `libze_intel_gpu.so` library, which I see in the `intel-compute-runtime.drivers`.

I tested setting `OLLAMA_INTEL_GPU=1` (with `OLLAMA_DEBUG=1`) in the module settings and see the following logs:

```
ollama[x]: time=x level=DEBUG source=gpu.go:488 msg="discovered GPU libraries" paths=[]
ollama[x]: time=x level=DEBUG source=gpu.go:435 msg="Searching for GPU library" name=libze_intel_gpu.so
ollama[x]: time=x level=DEBUG source=gpu.go:454 msg="gpu library search" globs="[/var/lib/private/ollama/libze_intel_gpu.so* /usr/lib/x86_64-linux-gnu/libze_intel_gpu.so* /usr/lib*/libze_intel_gpu.so*]"
```

It'd be nice to see an intel/openapi/sycl support added.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327999
