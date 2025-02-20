From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.7 -> 0.5.11
Date: Thu, 20 Feb 2025 01:15:25 +0000
Message-ID: <383387.c2670148147@nixpkgs.nixlore.dev>
In-Reply-To: <383387@nixpkgs.nixlore.dev>
References: <383387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383387#issuecomment-2670148147
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm unable to get `ollama-rocm` to utilize my GPU. I set `HSA_OVERRIDE_GFX_VERSION`, and `ollama serve` logs that it is using the rocm runner, but I don't see any GPU utilization in `radeontop`, not with large or small models.
> 
> Also, `ollama-rocm` fails to build on this branch, but after rebasing it on the most recent master, it seems to build fine, so this PR isn't at fault. However, it seems you didn't even test that `ollama-rocm` builds on your branch? Were you unaware that neither an AMD GPU nor ROCm drivers are required to build `ollama-rocm`?
> 
> CI now checks that nix files are formatted with `nixfmt`, so try not to forget that. I configured my text editor to use `nixfmt` on file save, you may want to consider doing something similar.

Sorry, I originally was on a newer master but actually cherry packed back to a few weeks ago, so I could point my system flakes at this to try with gcc.arch set (without 3 days of compiling everything under this). 

I can reformat if that is best. I generally prefer not to reformat lines I'm not changing to keep the git blame simpler, and it seems like this was not formatted in the past. I do have nixfmt set up.

Are you able to run with strace in case it's a lib issue? I didn't have to change anything for cuda to work, but certainly the build system changed pretty dramatically.
