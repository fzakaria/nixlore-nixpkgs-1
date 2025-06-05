From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wikiman: build actual sources
Date: Thu, 05 Jun 2025 09:32:53 +0000
Message-ID: <414184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414184
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current wikiman implementation into nixpkgs is missing most of its sources by default. This is by design — on most mutable distributions, [upstream](https://github.com/filiparag/wikiman) advises to download and operate on a makefile directly to fetch the wikis yourself. Said makefile is intended to build and copy the documentation to `/usr/share/doc`. This would obviously not work on NixOS.

I see two ways of fixing that:

1. Patching wikiman and its Makefile to operate on `/var` (dynamically updated documentation has a place in `/var`, in my opinion) and bundling a helper script that allows to fetch the docs manually via the official makefile;
2. Making wikiman overridable with wikis to bake into it at build time. Let the user decide what wikis they need, and the next rebuild would fetch it for them. This would be more nix-friendly, but difficult to pull off as there is no way I know of to grab concrete snapshots of the docs wikiman uses

---
GitHub: https://github.com/NixOS/nixpkgs/issues/414184
