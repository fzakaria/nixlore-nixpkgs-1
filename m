From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sat, 04 Jan 2025 09:02:43 +0000
Message-ID: <367695.c2570859944@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2570859944
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @vikanezrimaya Looks like the `llama-cpp` that is embedded within ollama is not being built with ROCm support. If others want to take a look, it's probably a build issue and not a ROCm issue.

I'd say it seems like it also could be a runtime issue. I found a `lib/runners` directory that contains all the Ollama runners, and I was able to use the following command to manually launch a runner on a GPU:

```console
$ nix build nixpkgs#ollama-rocm
$ sudo -u ollama env LD_LIBRARY_PATH=$(readlink -f result/lib/runners/rocm_avx) $(readlink -f result/lib/runners/rocm_avx/ollama_llama_server) --model /persist/services/ollama/models/blobs/sha256-ed5cd7dbde6e2b5fb2d9926857ecf0f73ae3509ac1efd119ee54584d7a724688 --ctx-size 8192 --batch-size 512 --n-gpu-layers 29 --threads 8 --parallel 4 --port 43731 -verbose &>/dev/null &
$ curl --silent -X POST -H "Content-Type: application/json" -d '{"prompt": "Hi! Tell me about yourself."}' http://localhost:43731/completion | jq --unbuffered -j .content
```

That does indeed work, which makes me think the Ollama app itself does something weird and ignores the GPU runner, or launches it incorrectly, as evidenced by the presence of the following line in the system log above:

```
Jan 03 13:14:36 rafflesia ollama[33219]: time=2025-01-03T13:14:36.705+03:00 level=INFO source=server.go:589 msg="waiting for server to become available" status="llm server error"
```
