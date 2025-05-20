From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Tue, 20 May 2025 17:44:13 +0000
Message-ID: <406531.c2895316871@nixpkgs.nixlore.dev>
In-Reply-To: <406531@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#issuecomment-2895316871
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay! Per our conversation earlier today @SomeoneSerge:

- All of `cudaLib`, `cudaData`, and `cudaFixups` exist in a single fixed point outside of all the CUDA package set fixed points, at the top-level inside the attribute `_cuda` (as an alternative to `_cudaInternal`)
- `cudaLib` is now just the utilities (it's what was previously called `cudaLib.utils`)
- All the data is split out into `cudaData`
- `fixups` is now `cudaFixups`

Your changes in #406740 should now be able to be added to, or consolidated with, `cudaData`.
