From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: enable ROCm support
Date: Wed, 21 Aug 2024 08:32:12 +0000
Message-ID: <296468.c2301471579@nixpkgs.nixlore.dev>
In-Reply-To: <296468@nixpkgs.nixlore.dev>
References: <296468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296468#issuecomment-2301471579
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still have to do the following in nixpkgs to get gpu support
> nix-build --arg config '{ rocmSupport = true; }' -A btop

This is by design? The `btop` attribute in `nixpkgs` instantiated without any extra options is a cpu-only `btop`. If you want to link ROCm/CUDA, you configure nixpkgs or the individual package (note: not nix) to enable the GPU support.

> so this should still be open.

The original issue was about ROCm support being broken even when explicitly requested with `rocmSupport = true`. That issue has been addressed.

Sounds like what you want is to "link ROCm by default", regardless of `config.rocmSupport`, which is a separate issue. Note that while we could in principle do this to ROCm (it's not unfree, the only concern is it increases the closure size by orders of magnitude), CUDA will remain opt-in (we need hydra to cache `btop`, and hydra won't touch software tainted by nvidia EULA)
