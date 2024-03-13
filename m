From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Fix incorrect hash for riscv/ppc patch
Date: Wed, 13 Mar 2024 09:16:54 +0000
Message-ID: <295535.c1993891664@nixpkgs.nixlore.dev>
In-Reply-To: <295535@nixpkgs.nixlore.dev>
References: <295535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295535#issuecomment-1993891664
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash from `nix-prefetch-url` works because `nix-prefetch-url` already fetched what you pointed it at, and the specified hash is only checked against the actual fetching result if the latter is not already present. Same reason you could put the `src`'s `hash` into the `fetchpatch` call and have it not complain about a hash mismatch.
