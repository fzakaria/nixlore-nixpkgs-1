From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform support
Date: Fri, 25 Apr 2025 17:45:38 +0000
Message-ID: <401821.r2794867679@nixpkgs.nixlore.dev>
In-Reply-To: <401821@nixpkgs.nixlore.dev>
References: <401821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401821#pullrequestreview-2794867679
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if we can legitimately override RFC 0046’s tier definitions with a new system without another RFC, even if it wasn’t completely implemented.

I am also not convinced this new tier system is better than what we already have, as it is very vaguely defined (like the current state) but gives it unwarranted precision and bundles systems together weirdly. I think a new tier system would probably want to distinguish `aarch64-linux` and Darwin if it wants to communicate actual support effectively. Several `i686-linux` jobs are components of channel blockers and are built on Hydra, though it is unsupported for full desktop configurations; Musl is fairly load‐bearing through `pkgsStatic`; on the other hand, `loongarch64-linux` didn’t even have bootstrap tools a few days ago. I don’t understand why we’d have a tier 4 consisting solely of 32‐bit RISC‐V while presenting things to users as if there is viable ARMv5 or System/390 support. It also completely omits systems like `x86_64-freebsd`, which as i understand it can build entire bootable systems.

As an aside, this mixes triples and Nixpkgs doubles inconsistently; we should use the latter as it’s the standard within the project.

I think the current state of the documentation is more useful and better communicates the reality than this PR.
