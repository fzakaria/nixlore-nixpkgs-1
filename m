From: "MatthiasvB" <MatthiasvB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama: only sometimes running on GPU
Date: Fri, 14 Jun 2024 07:10:47 +0000
Message-ID: <319303.c2167379197@nixpkgs.nixlore.dev>
In-Reply-To: <319303@nixpkgs.nixlore.dev>
References: <319303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319303#issuecomment-2167379197
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've installed 0.1.42 and it has the same issue, plus it often starts to produce garbled output or even crashes, requiring to restart the ollama service. So I'm back to 0.1.38.

Some research yielded the command `sudo rmmod nvidia_uvm && sudo modprobe nvidia_uvm` from [here](https://github.com/ollama/ollama/blob/main/docs/gpu.md) as a possible fix for GPU discovery. On first sight, it seems to work
