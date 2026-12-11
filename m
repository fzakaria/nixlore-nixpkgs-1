From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyln-proto: build against bitstring 4.4.0
Date: Fri, 11 Dec 2026 23:34:25 +0000
Message-ID: <601051.c7638831324@nixpkgs.nixlore.dev>
In-Reply-To: <601051@nixpkgs.nixlore.dev>
References: <601051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601051#issuecomment-7638831324
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak  To be honest, I'm not sure which approach is better from the nixpkgs point of view. I can open a second PR with the override and we can decide which one to merge.

---

Some downsides of the override (Assisted-by: Claude Code (Claude Opus 5.5)):

1. **nixpkgs advises against it.** `pkgs/README.md` says overrides like this break easily, bitstring's maintainer won't be asked to review them, and people forget to remove them later.
2. **It is not shorter.** It has to change the version, source, dependencies, test inputs and test list.
3. **It can break without warning.** Anything it doesn't change comes from the bitstring 5 package, so a later edit there can break pyln-proto without anyone noticing.
