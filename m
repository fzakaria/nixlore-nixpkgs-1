From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucc: CUDA fixups
Date: Mon, 20 Jan 2025 18:19:17 +0000
Message-ID: <369956.c2603029033@nixpkgs.nixlore.dev>
In-Reply-To: <369956@nixpkgs.nixlore.dev>
References: <369956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369956#issuecomment-2603029033
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think there is a good solution — using a custom stdenv requires either universally changing the default stdenv and comes with the problems you mentioned or marking derivations in such a way that we could surgically replace the stdenv for those which use CUDA.

The alternative approach is to wrap NVCC and use setup hooks to ensure it has a compatible version of a compiler and that it doesn’t leak out. But then LTO won’t work because you’d be trying to optimize across binaries produced by different compiler versions.

For what it’s worth, I’ve taken the second approach of wrapping NVCC here (https://github.com/ConnorBaker/cuda-packages) and am trying to gauge the impact that causes (e.g., broken LTO).
