From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel-agent: init at 0.7.4; beszel: 0.6.2 -> 0.7.4
Date: Sun, 10 Nov 2024 14:00:44 +0000
Message-ID: <354978.c2466747915@nixpkgs.nixlore.dev>
In-Reply-To: <354978@nixpkgs.nixlore.dev>
References: <354978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354978#issuecomment-2466747915
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. I suggest you to modify based on my code.
> 2. Actually only subPackages should be modified. We can define generic.nix in beszel.passthru and call it in beszel-agent.

Subpackages IMHO make sense for stuff that is usually installed as a bundle (eg. *coreutils*), but I don't see any benefit in this case. Also, I doubt most nix/nixos users even know about subpackages... ([search.nixos.org](https://search.nixos.org) does not show them in any way)

Can you elaborate the benefit of having subpackages?

If it's to share version and hashes in order to make updating (marginally) less cumbersome, could we add a third `beszel-common.nix` file somewhere instead? (does the nixpkgs directory layout allow for such thing?)

In general... I don't think it's bad to have a modicum of replication for the sake of simplicity.
