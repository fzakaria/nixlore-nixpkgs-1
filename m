From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpt4all-cuda: No cuda acceleration
Date: Thu, 27 Jun 2024 23:03:46 +0000
Message-ID: <321928.c2195803618@nixpkgs.nixlore.dev>
In-Reply-To: <321928@nixpkgs.nixlore.dev>
References: <321928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321928#issuecomment-2195803618
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @VeilSilence, thanks for reporting the issue and finding the fix. Could you please submit a PR? Instead of using the wrapper you can add `autoAddDriverRunpath` to the package's `nativeBuildInputs` (best in the part of the list conditioned on `cudaSupport`).
> 
> > Probably something similar required for amd card.
> 
> That's the nice thing about ROCm: nothing of the sort is required; you can just link the driver directly, no need to play hide-n-seek with nvidia. However I don't see any `rocmPackages` references in the gpt4all expression or in the upstream repo, I'm not sure they support ROCm. One could still use the cuda version with amd devices, via `${zluda}/lib` in `LD_LIBRARY_PATH`

https://github.com/NixOS/nixpkgs/issues/298997 same issue, but with AMD card.
About sumbiting a PR. I don't feel confident enough in nixos to do such thing for now.
