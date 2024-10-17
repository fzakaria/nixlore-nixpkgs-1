From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: inherit {base,extra}Modules
Date: Thu, 17 Oct 2024 22:48:01 +0000
Message-ID: <349163.c2420757408@nixpkgs.nixlore.dev>
In-Reply-To: <349163@nixpkgs.nixlore.dev>
References: <349163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349163#issuecomment-2420757408
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, `baseModules` clearly aren't "host configuration",

I meant host configuration to be anything that affects `system.build.toplevel` (modulo any declarative containers referenced by it).

As a NixOS user I can pass a different set of `baseModules` and theoretically make it behave like NixBSD.
However, even without exaggerating, keep in mind that users will expect containers to work the same wherever they're installed; not just between hosts managed by the same user.

Do you really want to make NixOS containers decidedly less reproducible? This affects the "image" part of the container after all; not just runtime stuff.

> let's just propagate `extraModules` in `specialArgs` separately and use only them...

The same reasoning applies.

You are free to add similar wiring by hand, and it would also be ok to make it easier by adding a flag like I proposed to propagate those modules automatically, but it must be opt-in and per container.
Doing anything more implicit will be a problem for users, I can already see them complaining "So NixOS containers are less reproducible than Docker images, so why are we even doing this?"
