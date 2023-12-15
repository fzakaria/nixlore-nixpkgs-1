From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-wide: cudaPackages attributes should not cause default eval to fail
Date: Fri, 15 Dec 2023 04:34:05 +0000
Message-ID: <274319.c1857262299@nixpkgs.nixlore.dev>
In-Reply-To: <274319@nixpkgs.nixlore.dev>
References: <274319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274319#issuecomment-1857262299
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg, you're killing me. I'm running `Nixpkgs-review` on four different platforms with a total of seven different configurations and I'm not running into the eval error you are with Magma.

I suspect it's something to do with `magma-cuda` or `magma-cuda-static`, as those have `cudaSupport` forcibly set and that's the *only* reason OfBorg should be evaluating the build inputs gated by `cudaSupport` on unsupported platforms (like `Darwin`).

EDIT: Oh, right, `OfBorg` ignores `meta.broken`, so I need to set Darwin as a bad platform at the top level for the CUDA stuff.

EDIT2: Now it's failing while evaluating CUDA overrides: https://gist.github.com/GrahamcOfBorg/27410dc21a9025acf2a21363e2df48d2
