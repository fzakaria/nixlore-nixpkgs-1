From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpt4all-cuda: No cuda acceleration
Date: Tue, 25 Jun 2024 20:08:08 +0000
Message-ID: <321928.c2189878490@nixpkgs.nixlore.dev>
In-Reply-To: <321928@nixpkgs.nixlore.dev>
References: <321928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321928#issuecomment-2189878490
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @VeilSilence, thanks for reporting the issue and finding the fix. Could you please submit a PR? Instead of using the wrapper you can add `autoAddDriverRunpath` to the package's `nativeBuildInputs` (best in the part of the list conditioned on `cudaSupport`).

> Probably something similar required for amd card.

That's the nice thing about ROCm: nothing of the sort is required; you can just link the driver directly, no need to play hide-n-seek with nvidia. However I don't see any `rocmPackages` references in the gpt4all expression or in the upstream repo, I'm not sure they support ROCm. One could still use the cuda version with amd devices, via `${zluda}/lib` in `LD_LIBRARY_PATH`
