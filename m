From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: make build type configurable
Date: Wed, 21 May 2025 03:07:59 +0000
Message-ID: <399592.c2896427257@nixpkgs.nixlore.dev>
In-Reply-To: <399592@nixpkgs.nixlore.dev>
References: <399592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399592#issuecomment-2896427257
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing CLANGDWARF requires overriding edk2 to add lld to nativeBuildInputs and setting the stdenv to a llvm-based stdenv. Alternatively, using a nixpkgs built with crossSystem with `useLLVM  = true` and `linker = "lld"` should work.  See https://github.com/theo-os/nixos-config/blob/trunk/packages/edk2-pi4.nix#L43
Given that pkgsLLVM doesn't use lld, using clangdwarf by default under an llvm stdenv is a bad idea. That is why I went with this approach.
