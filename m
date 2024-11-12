From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Tue, 12 Nov 2024 22:28:27 +0000
Message-ID: <349360.c2471712790@nixpkgs.nixlore.dev>
In-Reply-To: <349360@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#issuecomment-2471712790
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @emilazy IIRC you wanted to work on a very orthogonal alternative to this.
> What do you think, should we start using this before your work is completed?

Hi! Yes, I still plan to work on https://github.com/NixOS/nixpkgs/issues/333702 for 25.05. However I’ve been watching this work with interest too and think it’s a great improvement – having to vendor for Git hashes is painful, and even if Nixpkgs uses a scheme like my proposal, this would still have use for out‐of‐tree users. So I think it’d be great to land this and prefer it over vendoring more `Cargo.lock` files just because of Git dependencies!

I think it might not sense to do a big treewide migration of existing Rust packages to use it if we’re going to turn around and migrate them to something with stronger properties (supporting easy patching of individual crates in one place, more reliable devendoring, insight into dependency graphs for supply chain security, etc.), but obviously my proposal still needs me to actually prototype it out, confirm that it works well, and refine it to the point where it can be merged into the tree before we could even start on that, so I don’t want to tell people how to spend their time or block incremental improvements at all :)
