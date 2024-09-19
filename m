From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Thu, 19 Sep 2024 16:31:23 +0000
Message-ID: <341219.c2361497392@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2361497392
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xivlauncher appears to be unaffected by this change as far as I can tell (for my own reference: `nixpkgs-review pr 341219 -p xivlauncher`)

> This has the side effect of potentially breaking people's uses of `steam-run`, which was used as a generic "escape hatch" for a lot of FHS-y things.

I will note that I frequently use `steam-run` in an ad-hoc way to run precompiled binaries; if there's a likelihood that this will break such usage due to now-missing dependencies, I think this needs a release notes entry, and potentially a Discourse post in the breaking changes thread, with some suggestion of how people should do that going forwards (something to the effect of "`nix-shell -p 'steam-run.override (old: { deps = old.deps ++ [ libfoo ]; })'`", I guess – but I don't really know what goes inside the parens)
