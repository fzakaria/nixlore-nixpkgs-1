From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various python dependencies for stable-diffusion-webui
Date: Sun, 19 Nov 2023 15:37:46 +0000
Message-ID: <268015.c1817890596@nixpkgs.nixlore.dev>
In-Reply-To: <268015@nixpkgs.nixlore.dev>
References: <268015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268015#issuecomment-1817890596
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if we introduce these packages we also have to package the various scripts that come with:

- https://github.com/xinntao/facexlib/tree/master/inference
- https://github.com/mlfoundations/open_clip/blob/main/scripts/clipav1_vit_l16_i37_t8.sh
- https://github.com/TencentARC/GFPGAN/blob/master/inference_gfpgan.py

These packages are the minority that do come with a `setup.py` (although probably still not actually intended for redistribution, seeing how e.g. they do not handle the entry points), and even have reasonable top-level names. If we keep adding dependencies, we're going to end up with many packages that 1) can only work with `catchConflicts = false`, 2) require writing our own `pyproject.toml`s, 3) come with scripts and "assets" expected at locations relative to `__file__`

Maybe we need to already choose a policy for handling these issues?

My personal opinion is that it is OK to deviate from the upstream interfaces and use tools such as https://github.com/nix-community/nixpkgs-pytools/ to change the conflicting names, and it is OK to generate the `.dist-info` where upstream did not have any and relied on relative paths for the discovering dependencies
