From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] magma: general fixups
Date: Fri, 15 Mar 2024 19:41:17 +0000
Message-ID: <283777.c2000339489@nixpkgs.nixlore.dev>
In-Reply-To: <283777@nixpkgs.nixlore.dev>
References: <283777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283777#issuecomment-2000339489
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aaaaand Magma doesn't build dynamic libraries when we ask for static libraries (like for the CUDA build for PyTorch).

@SomeoneSerge you are prescient and I should not have doubted your wisdom -- the `installPhase` was fragile and did break.

EDIT: Fix is in #296249.
