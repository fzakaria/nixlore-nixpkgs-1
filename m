From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: deprecate ensurePermissions, fix ensureUsers for postgresql15
Date: Fri, 10 Nov 2023 18:26:19 +0000
Message-ID: <266270.c1806212535@nixpkgs.nixlore.dev>
In-Reply-To: <266270@nixpkgs.nixlore.dev>
References: <266270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266270#issuecomment-1806212535
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You don't need to migrate existing systems, just remove ensureUsers and ensurePermissions. The removal of those options is ignored (part of why they're broken in the first place).

I kind of disagree, if possible we should make it so people are able to actually migrate their current configuration to one that has the same semantics.

Otherwise we could just remove the `ensure*` options and tell everybody that this is state that has to be managed by hand.

Having it be in the configuration makes it easier to e.g: redeploy from a backup. And it isn't really any harder to make it so the new option can accommodate existing setups for migration.
