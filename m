From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Mon, 04 Aug 2025 09:33:28 +0000
Message-ID: <372170.c3149821369@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-3149821369
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @axelkar 

> infuse.nix

It is possible to add a translation layer like that on top, but for now I would recommend to stick to the normal module syntax, so that it's a bit easier to reason about potential changes we want to make to the implementation.

A crucial aspect of this new usage pattern of the module system is more extensive use of `imports`, in the context of submodules.

I didn't spot something for `imports` in infuse.nix just now.
_Modules_ aren't exactly _overriding_, so I don't know if it's the right place, but I haven't tried it.



> How do you specify dependencies on things that aren't managed by the current NixOS instance?

Currently we don't. Three possible solutions:
- Services should be robust to failure of external dependencies. Otherwise your distributed system gets weaker and harder to manage with every service you add. (Local services are just a "special" case of _distributed_ in this context, and not special at all when it comes to this aspect.) Startup can be seen as just the resolution of the previous failure to be available. => Make the service implementation keep trying instead of giving up.
- Use more of the optional systemd options. More unit types can be forwarded by this NixOS integration (`system.services` etc).
- Write NixOS services and such. We could argue that some things relate between a service and the system, and are not an intrinsic part of the modular service. This would seem unsatisfying, but maybe modular services are just a small piece in the puzzle.

> Seeing as modifying global state is disallowed

:+1: That is definitely an important aspect of this system. I assume you mean host-global, and that would be the domain of normal NixOS modules; those model a whole host.
Something is only "global" when the host isn't considered part of the data model.



> Could this be expanded to support systemd's `DynamicUser`? I.e. don't create a user.

We might want to make that the default setting, perhaps?



> Also let's use abstractions and FHS as much as we can: e.g. [systemd's `StateDirectory`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=).

SGTM. If other process manager integrations can also provide a degree of compatibility with features like that, we could even make them part of the portable interface.
