From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow customizing fetchurl hashedMirrors
Date: Tue, 20 May 2025 13:47:22 +0000
Message-ID: <409010.c2894481840@nixpkgs.nixlore.dev>
In-Reply-To: <409010@nixpkgs.nixlore.dev>
References: <409010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409010#issuecomment-2894481840
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would you feel about just dropping the mirrors that have caused you issues?

Although dropping problematic mirrors would help some cases, allowing customizations to the set of mirrors remains a primary concern for us: We're working in a company scenario where access to external urls is deliberately blocked by firewalls, and package sources must be fetched through company-internal mirrors.

The customizations we want to apply to the mirror list include e.g. replacing `hashedMirrors = ["https://tarballs.nixos.org"]` with `hashedMirrors = [COMPANY_INTERNAL_MIRROR]`. In short, changes that would not be appropriate to merge into nixpkgs.

Adding this customization point allows us to get away with a configuration change rather than having to patch nixpkgs in our deployment.

> Then when all of these entries have only one URL we can think about dropping the mechanism entirely.

Do you mean dropping the `mirror://` scheme altogether? Even if each mirror only has one URL associated with it, I still appreciate the abstraction it offers, especially for mirrors that are used by a _lot_ of packages.
