From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treefmt: add configuration wrappers
Date: Sat, 15 Mar 2025 15:00:30 +0000
Message-ID: <390147.r2687867150@nixpkgs.nixlore.dev>
In-Reply-To: <390147@nixpkgs.nixlore.dev>
References: <390147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390147#pullrequestreview-2687867150
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting! I'll take a detailed look later, but my initial reaction is that I don't totally understand the motivation here. My thinking is that people can already get a nice, modular configuration of treefmt if they use [treefmt-nix with flake-parts](https://github.com/numtide/treefmt-nix?tab=readme-ov-file#flake-parts). Just thinking out loud, here are some reasons that this PR could be nice:

1. As you mention in your OP, this could simplify the implementation nixfmt-tree package, which by virtue of living in nixpkgs, cannot depend on treefmt-nix.
2. There are folks out there who might not be using flakes or flake-parts, and this would let them modularize their configuration.
   - Wouldn't it be better to address this in treefmt-nix itself, though?
3. Anything else?
