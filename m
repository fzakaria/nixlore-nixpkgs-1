From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gromacs: builds possibly non-deterministic, pick up builder's cpu features
Date: Tue, 28 Nov 2023 10:03:56 +0000
Message-ID: <270525.c1829487888@nixpkgs.nixlore.dev>
In-Reply-To: <270525@nixpkgs.nixlore.dev>
References: <270525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270525#issuecomment-1829487888
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think so, we just add gccarch-whatever to requiredSystemFeatures and Nix would choose the appropriate remote builder

I mean you can set it via this line https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/science/molecular-dynamics/gromacs/default.nix#L6C6-L6C6 to whatever level of optimisation suits you.

However, I also think that there is no point in building it by default in Nixpkgs. I agree that it would be nice to have a global flag to optimise packages and ideally this could happen via setting localSystem (https://nixos.wiki/wiki/Build_flags). But I've never got it working as deep in the dependency tree bootstrapping RustC already fails. As long as the RFC for x86-64-v3 isn't accepted yet, we should keep distributing the least common denominator.
