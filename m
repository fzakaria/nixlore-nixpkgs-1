From: "raj-magesh" <raj-magesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: python3.12-torch is marked as broken, refusing to evaluate.
Date: Thu, 06 Feb 2025 20:54:36 +0000
Message-ID: <379354.c2640997241@nixpkgs.nixlore.dev>
In-Reply-To: <379354@nixpkgs.nixlore.dev>
References: <379354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379354#issuecomment-2640997241
X-GitHub-Login: raj-magesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still a noob, so take all this with a grain of salt.

`nixpkgs.config.rocmSupport = true` seems to control whether many packages in `nixpkgs` are built with ROCm support (i.e. AMD's general GPU computation libraries, equivalent to CUDA on Nvidia).

From my lurking on various issue trackers here, ROCm packages seem to be a massive headache to package in general, and probably even more so with Nix/NixOS.

I haven't used `open-webui` before, but I want to try it out. I'm planning to mostly use it with `ollama` (whose ROCm support works after a recent commit), so I don't know if I really need `open-webui` itself built with ROCm support. I suppose I could just disable global ROCm support (i.e. `nixpkgs.config.rocmSupport = false`) and enable it selectively for e.g. `ollama` but I'd rather the broken packages (`open-webui`, `tabby`, etc.) get properly fixed.
