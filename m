From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama-rocm: Ollama-rocm 0.5.4 is broken (at least for me on RX 7900 XTX), while 0.5.1 still works
Date: Wed, 22 Jan 2025 14:23:17 +0000
Message-ID: <375359.c2607383789@nixpkgs.nixlore.dev>
In-Reply-To: <375359@nixpkgs.nixlore.dev>
References: <375359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375359#issuecomment-2607383789
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I still have the issue even with a module from master. How it was on stable 24.11:
```text
Jan 22 17:20:52 desktop ollama[160537]: time=2025-01-22T17:20:52.170+03:00 level=WARN source=amd_linux.go:445 msg="amdgpu detected, but no compatible rocm library found.  Either install rocm v6, or follow manual install instructions at https://github.com/ollama/ollama/blob/main/docs/linux.md#manual-install"
```

How it is on master module:
```text
Jan 22 17:52:59 desktop ollama[196524]: time=2025-01-22T17:52:59.580+03:00 level=WARN source=amd_linux.go:349 msg="unable to verify rocm library: no suitable rocm found, falling back to CPU"
```

GPU is RX 6900 XT, rocm works in Blender just fine.

```text
$ ollama --version
Warning: could not connect to a running Ollama instance
Warning: client version is 0.5.7
```
