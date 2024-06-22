From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add option for `HSA_OVERRIDE_GFX_VERSION`
Date: Sat, 22 Jun 2024 15:22:19 +0000
Message-ID: <321664.c2184072411@nixpkgs.nixlore.dev>
In-Reply-To: <321664@nixpkgs.nixlore.dev>
References: <321664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321664#issuecomment-2184072411
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kira-bruneau since your gpu doesn't work with rocm without HSA_OVERRIDE_GFX_VERSION, could you test ollama-rocm from this pr and see if rocm works correctly without you setting HSA_OVERRIDE_GFX_VERSION manually?

See my [earlier comment](https://github.com/NixOS/nixpkgs/pull/321664#discussion_r1649727925) for details, but essentially HSA_OVERRIDE_GFX_VERSION needs to be unset (**not** just set to an empty string) for the default value to be set in ollama's wrapper script. In bash thats `unset HSA_OVERRIDE_GFX_VERSION`, in fish it's `set -e HSA_OVERRIDE_GFX_VERSION`.

Alternatively, you could set HSA_OVERRIDE_GFX_VERSION to "0", the same as what the wrapper would use as a default, if that's more convenient.

You may also need to set `OLLAMA_HOST=127.0.0.1:11435` if you already have the ollama service running.

I'm hoping since both our gpus aren't used by rocm without setting HSA_OVERRIDE_GFX_VERSION, and mine works even when setting it to a garbage value, your gpu will also work without needing to manually define HSA_OVERRIDE_GFX_VERSION as a valid gfx version. If so, then that's good evidence that many other users' gpus will behave similarly, making using rocm easier for many more people.
