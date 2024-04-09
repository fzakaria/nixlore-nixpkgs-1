From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests/k3s: can't run tests: error: 'k3s_1_24' has been removed from nixpkgs as it has reached end of life
Date: Tue, 09 Apr 2024 18:39:08 +0000
Message-ID: <302883.c2045850704@nixpkgs.nixlore.dev>
In-Reply-To: <302883@nixpkgs.nixlore.dev>
References: <302883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302883#issuecomment-2045850704
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect `nix-build` is using some **extraneous** old nixpkgs version that has `k3s` pointing out to `k3s_1_24` still.
So you get this mismatch from current nixpkgs and your system environment.

Resolution, I think, is to avoid using:
> nix-build default.nix -A single-node

...to test K3s, as that uses nixpkgs from environment.

(Your `nix-channel` would have to be in sync with current nixpkgs unstable for that to work.)
