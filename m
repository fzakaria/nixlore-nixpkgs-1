From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gromacs: builds possibly non-deterministic, pick up builder's cpu features
Date: Tue, 28 Nov 2023 08:46:42 +0000
Message-ID: <270525.c1829353698@nixpkgs.nixlore.dev>
In-Reply-To: <270525@nixpkgs.nixlore.dev>
References: <270525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270525#issuecomment-1829353698
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, that it should be built in deterministic manner. Gromacs detects the CPU features here, but does it really build the code with the detected flags? It should accept the SIMD flags (see here https://github.com/NixOS/nixpkgs/blob/627dda7f87a1a6ec2a39be3ac11c009c3f759524/pkgs/applications/science/molecular-dynamics/gromacs/default.nix#L71). Did that break?

However, I think we should not build it with x86_64-v3 support turned on by default. I would be happy if everything would be built with AVX2 per default, but this is not the nixpkgs standards at moment and we should to keep things consistent.

I would rather recommend to use an overlay to build optimized code. E.g. we (@sheepforce ) do that in our overlay (https://github.com/Nix-QChem/NixOS-QChem/blob/813b42461681186d483fd74f9973e20c1080017d/overlay.nix#L14).
That way you have much more control over the optimizations.


See also CPU flags discussion here: https://discourse.nixos.org/t/pre-rfc-gradual-transition-of-nixos-x86-64-baseline-to-x86-64-v3-with-an-intermediate-step-to-x86-64-v2/35924
