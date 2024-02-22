From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Thu, 22 Feb 2024 21:37:21 +0000
Message-ID: <289664.c1960359640@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#issuecomment-1960359640
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why not?

@getchoo for the [exact reason explained in the linked issue](https://github.com/NixOS/nixpkgs/issues/231513#issuecomment-1642394743). If and when `pnpm` changes their store format, suddenly every FOD derivation based on it is invalid and won't build anymore.

> there is already precedent for this in [other](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/misc/pot/default.nix?rgh-link-date=2024-02-22T21%3A23%3A43Z#L43) [packages](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ve/vesktop/package.nix?rgh-link-date=2024-02-22T21%3A23%3A43Z#L38)

This package shouldn't have been approved and merged in that state.

> how not having standard tooling should force us into dealing with the pretty big maintenance burden (and error prone process) of keeping a lockfile at parity with upstream.

Because when `pnpm` is updated and breaks our FODs, we have more churn to go through. Whereas creating lock files can easily be automated through update scripts if needed.
