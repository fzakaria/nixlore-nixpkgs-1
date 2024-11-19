From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama does not use gpu acceleration on 7900xtx
Date: Tue, 19 Nov 2024 18:56:56 +0000
Message-ID: <357345.c2486504657@nixpkgs.nixlore.dev>
In-Reply-To: <357345@nixpkgs.nixlore.dev>
References: <357345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357345#issuecomment-2486504657
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried setting [`services.ollama.rocmOverrideGfx`](https://search.nixos.org/options?channel=unstable&show=services.ollama.rocmOverrideGfx&from=0&size=50&sort=relevance&type=packages&query=ollama.rocmOverrideGfx) to something that your GPU might support? For example `11.0.0`.

For context, some GPUs that are officially supported don't work without setting `rocmOverrideGfx` (`HSA_OVERRIDE_GFX_VERSION`) ever since #320202 was merged, which reverted a change I made in #312608. The reason it *was* merged, even knowing that, is because otherwise every user would need to compile the rocm dependencies and `ollama-rocm` from scratch (which is so resource intensive that it was causing freezing and crashing on some weaker hardware), due to size limits for what packages are added to the binary cache. It's unfortunate, but there doesn't seem to be a good solution (at least, I wasn't able to find one).
