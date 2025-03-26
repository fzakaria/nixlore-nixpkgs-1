From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_26: fix cross
Date: Wed, 26 Mar 2025 17:53:52 +0000
Message-ID: <392832.c2755321715@nixpkgs.nixlore.dev>
In-Reply-To: <392832@nixpkgs.nixlore.dev>
References: <392832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392832#issuecomment-2755321715
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It really doesn’t feel like idiomatic Nixpkgs code to me, even for a large package set. There’s parts of the packaging that look load‐bearing but are pure dead code in Nixpkgs, and I think the complexity of `packaging/components.nix` would have generated substantial review feedback if it wasn’t just being vendored in from the Nix repository.

But I’m more concerned about the fact that the freeze is on the horizon and stuff is still broken because of it. The package wasn’t split up prior to 2.26, and I think splitting it up currently doesn’t give a practical benefit, so having a working `nixVersions.latest` in the next stable release should take precedence over having it split up, surely?
