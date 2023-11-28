From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gromacs: builds possibly non-deterministic, pick up builder's cpu features
Date: Tue, 28 Nov 2023 09:34:02 +0000
Message-ID: <270525.c1829432359@nixpkgs.nixlore.dev>
In-Reply-To: <270525@nixpkgs.nixlore.dev>
References: <270525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270525#issuecomment-1829432359
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think there's anything wrong with enabling extra architectures for individual packages (same as some of the packages built by Hydra include ROCm support), and I suspect that this is one of the very few packages where this might make a difference. We can have a separate attribute for the baseline build too.

I am sure it would make a significant difference (haven't benchmarked it). The Rocm support should not break the build on a system that does not a have GPU. However, enabling AVX2 compiler flags (i.e. no runtime detection) will break it on a CPU that does not support it. Thus we should keep it line with what is common practice/accepted standard  in nixpkgs. 
There is still an surprising amount of older machines out there that does not support AVX2. Note that VMs also does not always support AVX2 (even though the host CPU does).
