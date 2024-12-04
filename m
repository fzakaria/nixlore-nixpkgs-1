From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix: Generated file not formatted
Date: Wed, 04 Dec 2024 19:01:53 +0000
Message-ID: <358025.c2518322506@nixpkgs.nixlore.dev>
In-Reply-To: <358025@nixpkgs.nixlore.dev>
References: <358025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358025#issuecomment-2518322506
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we could use @MattSturgeon's solution to keep it backwards compatible, since in practice all we'll do is pass every element of the JSON array to `fetchNuGet` anyways, new features available on JSON will also be available on the nix version.

We could add a trace/warning of deprecation on the nix file for a while until we eventually remove it in another release. Doing what Matt suggested was my idea initially to avoid any breaking changes in-tree and off-tree.
