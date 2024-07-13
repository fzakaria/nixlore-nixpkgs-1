From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope 3.14.23 broken
Date: Sat, 13 Jul 2024 14:12:05 +0000
Message-ID: <326591.c2226922089@nixpkgs.nixlore.dev>
In-Reply-To: <326591@nixpkgs.nixlore.dev>
References: <326591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326591#issuecomment-2226922089
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so possible solutions:
1 - simple but less optimal: add a symlink below this line: https://github.com/NixOS/nixpkgs/blob/4d9989e5a54d81f5112c58d84c131348f182f940/nixos/modules/programs/gamescope.nix#L19
2 - complex but more Nix-friendly: find the exec portion in C code and patch it to find the executable in $out/bin/
3 - alternative similar to (1): add $out/bin to wrapper's PATH (using makeWrapper argument)

Good opportunity to open a PR with any of these solutions, tag the module and package's maintainers, and make the requested changes (which might be even a change of which strategy). Don't worry, the worst thing that could happen is your PR being closed to favorite a committer's PR, it's still seen as a good contribution (and good opportunity to learn).
