From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-scripts: just don't depend on Nix
Date: Wed, 02 Apr 2025 07:26:56 +0000
Message-ID: <395147.c2771575450@nixpkgs.nixlore.dev>
In-Reply-To: <395147@nixpkgs.nixlore.dev>
References: <395147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395147#issuecomment-2771575450
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, everything looks OK...
I saw that the other `fetch*` scripts don't even use `nix-prefetch-*`.

IMO there should be a comment in the file stating why nix isn't declared as an input. (For clarity's sake and so that people don't add it back.)

Also small question: do dependency cycles usually go in the direction?
What you wrote:
`nix-prefetch-git -> fetchCargoVendor -> ruby (yjit) -> asciidoctor -> git-lfs -> nix-prefetch-git`
What I think is more readable (going left to right, dependents pointing at dependencies)
`nix-prefetch-git -> git-lfs -> asciidoctor -> ruby (yjit) -> fetchCargoVendor -> nix-prefetch-git`

I wasn't able to find other chains like this in tree (because I guess I'm bad at grepping) so I don't know other examples to see which is usually used.
