From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Interaction between the accelerator back-end (CUDA and ROCm) support flags
Date: Tue, 21 Nov 2023 17:20:14 +0000
Message-ID: <268919.c1821343764@nixpkgs.nixlore.dev>
In-Reply-To: <268919@nixpkgs.nixlore.dev>
References: <268919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268919#issuecomment-1821343764
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For packages that do support building with both `cudaSupport` and `rocmSupport` enabled, I could imagine that some user may desire to be able to do so, eg managing a single package cache across multiple machines. Unfortunately packages that disallow building with both, like magma, lead to a wrinkle in this.

Perhaps we ought to treat it like `cudaCapabilities`? Eg `config.gpuBackends` is a list (not sure if nix has a set type?) that can contain nothing, just "cuda", just "rocm", or both.
