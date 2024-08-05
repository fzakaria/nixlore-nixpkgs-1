From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Mon, 05 Aug 2024 16:52:23 +0000
Message-ID: <332350.c2269502737@nixpkgs.nixlore.dev>
In-Reply-To: <332350@nixpkgs.nixlore.dev>
References: <332350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332350#issuecomment-2269502737
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming your `config.boot.kernelPackages` is `linuxPackages_latest`, the error is actually a bit earlier, but since it compiles in parallel it gets buried:

```console
nvidia-x> /build/NVIDIA-Linux-x86_64-470.256.02/kernel/nvidia/os-mlock.c: In function 'nv_follow_pfn':
nvidia-x> /build/NVIDIA-Linux-x86_64-470.256.02/kernel/nvidia/os-mlock.c:23:12: error: implicit declaration of function 'follow_pfn'; did you mean 'follow_pte'? [-Werror=implicit-function-declaration]
nvidia-x>       |            ^~~~~~~~~~
nvidia-x>       |            follow_pte
```

It looks like this driver does compile with `linuxPackages_6_9`, so it appears to have broken with linux 6.10.
