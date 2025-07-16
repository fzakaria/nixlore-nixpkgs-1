From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_30: 1.30.13+k3s1 -> 1.30.14+k3s1
Date: Wed, 16 Jul 2025 19:12:34 +0000
Message-ID: <422216.c3079957441@nixpkgs.nixlore.dev>
In-Reply-To: <422216@nixpkgs.nixlore.dev>
References: <422216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422216#issuecomment-3079957441
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am getting the same error building locally via nixpkgs-review

I guess that nixpkgs-review worked for me because I had the FOD in the nix store already.

However, the problem is that `nix-prefetch-url` provides another hash than `pkgs.fetchurl` needs. I don't understand why it stopped working all of a sudden and I don't see a way to fix it for now. `nix store prefetch-file` also provides the same "wrong" hash as `nix-prefetch-url`. Since traefik didn't change, the hashes also didn't change, I just rolled them back  so they don't block k3s updates any longer. Will do the same for the other k3s update PRs.
