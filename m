From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gromacs: builds possibly non-deterministic, pick up builder's cpu features
Date: Tue, 28 Nov 2023 09:13:02 +0000
Message-ID: <270525.c1829396174@nixpkgs.nixlore.dev>
In-Reply-To: <270525@nixpkgs.nixlore.dev>
References: <270525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270525#issuecomment-1829396174
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I think we should not build it with x86_64-v3 support turned on by default. I would be happy if everything would be built with AVX2 per default, but this is not the nixpkgs standards at moment and we should to keep things consistent.

I don't think there's anything wrong with enabling extra architectures for individual packages (same as some of the packages built by Hydra include ROCm support), and I suspect that this is one of the very few packages where this might make a difference. We can have a separate attribute for the baseline build too.

> It should accept the SIMD flags

Yes, but the fact that it still tries to inspect the builder is concerning. I'll check diffoscope


> See also CPU flags discussion here: https://discourse.nixos.org/t/pre-rfc-gradual-transition-of-nixos-x86-64-baseline-to-x86-64-v3-with-an-intermediate-step-to-x86-64-v2/35924

Yes, I'm aware of this drama
