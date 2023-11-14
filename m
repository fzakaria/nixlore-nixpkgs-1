From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Tue, 14 Nov 2023 16:45:15 +0000
Message-ID: <267247.c1810666773@nixpkgs.nixlore.dev>
In-Reply-To: <267247@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#issuecomment-1810666773
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> E.g. propagatedBuildInputs = optionals isJetson [ cuda_compat ]

There's a bunch of places, currently in `build-cuda-redist-package.nix` where we tell autopatchelf to ignore the missing Runpath for `libcuda.so` - we need to make that optional on cuda_compat availability
