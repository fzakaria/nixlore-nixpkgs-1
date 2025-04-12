From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/scripts/update: default to nix-update-script
Date: Sat, 12 Apr 2025 14:24:23 +0000
Message-ID: <398131.c2798851175@nixpkgs.nixlore.dev>
In-Reply-To: <398131@nixpkgs.nixlore.dev>
References: <398131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398131#issuecomment-2798851175
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You would still have to set it if you want @r-ryantm to use `nix-update`.

Yes, correct. The examples I listed above were cases where r-ryantm did its job without it, though. So in those cases... it feels like additional noise only.

> This is a duplicate of https://github.com/NixOS/nixpkgs/pull/325074.

Thanks for the context, I wasn't aware of that. Much of that discussion is about the behavior of r-ryantm when auto-updating.

I might be missing something, but I don't think changes to the maintainers update script affect r-ryantm *at all*. Thus...

> I still [remain unconvinced](https://github.com/NixOS/nixpkgs/pull/325074#issuecomment-2211821719).

... at least 2 of the 4 points raised here don't apply, possibly the last one, too (because you'd have to check everything that the update script does manually anyway).

This leaves us with the "slowdown for many packages". To be specific, this only applies to a very specific scenario:
- A maintainer with many packages.
- Where a large portion of those does not have an update script set.
- But the maintainer still chooses to use the maintainers/update script.

Could you elaborate a bit on that specific case? It seems odd to me. Why would someone with a large number of packages to maintain **not** want to update them automatically via this script?

Also, once you're dealing with many packages, there are other options of the maintainer update script that you can use to filter etc.

I'm not convinced by this argument, yet.
