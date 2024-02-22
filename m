From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Thu, 22 Feb 2024 21:23:43 +0000
Message-ID: <289664.c1960338878@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#issuecomment-1960338878
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @getchoo just took a look, using a FOD which calls pnpm directly is not the way to go about packaging pnpm dependencies

why not?

> and until https://github.com/NixOS/nixpkgs/issues/231513 is fixed, we have to get around that issue by using yarn or npm packaging.

why? there is already precedent for this in [other](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/misc/pot/default.nix#L43) [packages](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ve/vesktop/package.nix#L38), with the former even being another tauri package using it for the same purpose. i genuinely don't see a reason as to why this *shouldn't* be used, or how not having standard tooling should force us into dealing with the pretty big maintenance burden (and error prone process) of keeping a lockfile at parity with upstream. 

if there's a more robust solution that doesn't drastically increase maintenance, i'd love to see it; but having our own lockfile from a different package manager is not it.
