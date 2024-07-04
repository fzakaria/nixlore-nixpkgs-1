From: "mirrexagon" <mirrexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: init at 1.66
Date: Thu, 04 Jul 2024 10:24:59 +0000
Message-ID: <314450.c2208635912@nixpkgs.nixlore.dev>
In-Reply-To: <314450@nixpkgs.nixlore.dev>
References: <314450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314450#issuecomment-2208635912
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DontEatOreo I'm not sure if it is the same issue as @KiruyaMomochi is reporting, but for me, attempting to run koboldcpp with `--usecublas` gives me a message like this whenever it attempts to use CUDA:

```
ggml_cuda_init: failed to initialize CUDA: CUDA driver is a stub library
```

I notice that this issue appears to be similar: https://github.com/NixOS/nixpkgs/issues/320145
And it was fixed in the linked PR involving `addDriverRunpath`: https://github.com/NixOS/nixpkgs/pull/324387

I don't yet know enough about how that works to fix it here.

EDIT: I found out part of my specific problem was because I hadn't set `hardware.graphics.enable = true;` on my server - however, I still had to build koboldcpp with `autoAddDriverRunpath` in `nativeBuildInputs` for it to stop giving me those errors. However, it has different errors later which I unfortunately don't have recorded, something about things being compiled for version 520 but we are currently on version 520. After setting `CUDA_DOCKER_ARCH = "all";` in the derivation, and now it appears to work entirely correctly. I am using a Pascal GPU (GTX 1080), so I didn't select `all-major`.
