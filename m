From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform support
Date: Fri, 25 Apr 2025 17:57:38 +0000
Message-ID: <401821.c2831071008@nixpkgs.nixlore.dev>
In-Reply-To: <401821@nixpkgs.nixlore.dev>
References: <401821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401821#issuecomment-2831071008
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure if we can legitimately override RFC 0046’s tier definitions with a new system without another RFC, even if it wasn’t completely implemented.

I'm not sure either but would we ask the SC about this?

> I am also not convinced this new tier system is better than what we already have, as it is very vaguely defined (like the current state)

How is it vague?

> but gives it unwarranted precision and bundles systems together weirdly.

Wdym?

> I think a new tier system would probably want to distinguish `aarch64-linux` and Darwin if it wants to communicate actual support effectively

Distinguish how?

> Several `i686-linux` jobs are components of channel blockers and are built on Hydra, though it is unsupported for full desktop configurations; Musl is fairly load‐bearing through `pkgsStatic`; on the other hand

Not sure how we could convey that on a tier system like this.

> `loongarch64-linux` didn’t even have bootstrap tools a few days ago.

Yes but it is at tier 3 support now, even if it is new.

> I don’t understand why we’d have a tier 4 consisting solely of 32‐bit RISC‐V while presenting things to users as if there is viable ARMv5 or System/390 support.

I made this tier list based on the files I saw present. If there's a platform we have like s390x but hasn't been updated in years, we probably should just remove them.

> It also completely omits systems like `x86_64-freebsd`, which as i understand it can build entire bootable systems.

But that's fixed now, I updated it to reflect that. I'm not aware of the state of FreeBSD support.

> As an aside, this mixes triples and Nixpkgs doubles inconsistently; we should use the latter as it’s the standard within the project.

The problem with doubles is they only convey the architecture and kernel. We support more than that with the ABI. FreeBSD triples will likely make us have another problem since their triples seem to have `arch-vendor-kernel` instead of `arch-kernel-abi`.

> I think the current state of the documentation is more useful and better communicates the reality than this PR.

That's fair but it doesn't reflect the current state of nixpkgs. I made this because I've seen [zig's tier system](https://ziglang.org/download/0.14.0/release-notes.html#Tier-System) and it communicates support very well. I'd like to be able to effectively communicate what is and is not supported in nixpkgs.
