From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Interface for optional unfree dependencies
Date: Wed, 22 Mar 2023 00:03:03 +0000
Message-ID: <295032.c1988792970@nixpkgs.nixlore.dev>
In-Reply-To: <295032@nixpkgs.nixlore.dev>
References: <295032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295032#issuecomment-1988792970
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>With the current nixpkgs, this seems quite hard to achieve

No, you only have to replace `enableUnfree ? false` with `enableUnfree ? config.nixpkgs.config.enableUnfree` (example name) in the 8 packages that have it. Those with true can keep that. Trivial change.

>before discussing "unfree" dependencies, there must be probably a discussion on how a end-user discovers optional dependencies

that's an unrelated topic which does not block this one. the current situation is they don't

>it will introduce an extra headache

yes, and that should be made very clear. and users will still complain and think nixos is bad

the current situation is, you have to enable it for every package separately. which is also a headache i think
but maybe even if a user don't care about licenses, the free version of a package is good enough in 99% of situations and enabling it manually is totally fine in the 1% situations where specific features are needed.
