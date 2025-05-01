From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta: wrap maintainers attribute to include team members
Date: Thu, 01 May 2025 09:33:47 +0000
Message-ID: <402991.c2844523154@nixpkgs.nixlore.dev>
In-Reply-To: <402991@nixpkgs.nixlore.dev>
References: <402991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402991#issuecomment-2844523154
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe why it was done the existing way is that meta is mostly a dumb passthrough on mkDerivation. Fully agreed, though, if it can be done this way it would be preferable and would make sure everything is OK downstream. Ultimately it should just be syntactic sugar instead of needing to change things in 3 places.

So basically, I propose much the same as @JohnRTitor: move the code responsible for computing the maintainer list to ping inside mkDerivation. The teams metadata can be accessible, but accessing maintainers on the meta of any derivation should be backwards-compatible. (Ultimately that change will avoid the need for a revert, too. It will also avoid the need for a change on Repology and search.nixos.org. Maintainers wasn't explicitly a formally stable API, but we should treat it that way at this point).
