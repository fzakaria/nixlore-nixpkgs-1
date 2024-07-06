From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripts/update: Set nix-update-script by default
Date: Sat, 06 Jul 2024 17:08:17 +0000
Message-ID: <325074.c2211821719@nixpkgs.nixlore.dev>
In-Reply-To: <325074@nixpkgs.nixlore.dev>
References: <325074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325074#issuecomment-2211821719
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is similar to the debate between whitelists vs blacklists. Generally, I prefer the former since there can be issues that require human evaluation. But I acknowledge that it takes much more work.

> * There's minimal harm to a non-functional update script. The auto update fails, and that's it.

On the top of my head:

- It will slow down `update.nix` significantly for maintainers with many packages by attempting to download stuff that does not support it.
- For packages with multiple sources, it can update `src` while the other ones will remain stale.
  - This might cause r-ryantm to open a broken PR (not all packages are covered by tests).
- It will override r-ryantm’s native update sources, not sure what the effect can be.
- It might update to versions that are not considered stable (e.g. odd-unstable version scheme).
