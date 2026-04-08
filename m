From: "skoove" <skoove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape: TexText fail to detect GUI library
Date: Wed, 08 Apr 2026 04:29:24 +0000
Message-ID: <384042.c4203847170@nixpkgs.nixlore.dev>
In-Reply-To: <384042@nixpkgs.nixlore.dev>
References: <384042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384042#issuecomment-4203847170
X-GitHub-Login: skoove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I did not figure out yet how to apply this patch, such that it is contained within the nix store.

I think nix does have features for this, but dot remember exactly what they are called. I belive you can also create a derivation that will go in and apply the patch to the normal packages final result, essentially copy `${pkgs.inkscape-extensions.textext}/*` to `$out/`, and apply the patch that way, can probably do this inside a `pkgs.runCommand` easily enough. If i get a chance I will try this, but hopefully this can be a small pointer in the right direction.
