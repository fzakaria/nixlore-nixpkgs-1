From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ssh: disable `authorizedKeysInHomedir` by default (v2)
Date: Wed, 07 May 2025 14:09:48 +0000
Message-ID: <350097.c2858748761@nixpkgs.nixlore.dev>
In-Reply-To: <350097@nixpkgs.nixlore.dev>
References: <350097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350097#issuecomment-2858748761
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > many (if not most) configuration management systems will remove `authorized_keys` entries they do not manage. (by default)
> 
> [...] examples are not so important, because not everyone has the same mental model here.

That's a good point, and most of the users I know and asked, do also have a background in systems operations & management.  I see how users who do not share that background, might have widely-differing mental models of what the NixOS configuration does.

> > The change is gated on stateVersion, it's okay.
> 
> No, it's not. We have 4 different ways to warn people to not change stateVersion, yet _they do so, constantly_. [...] I've seen people even set really absurd values like `"unstable"` very often (I can find 174 people on github who [did exactly this](https://github.com/search?q=lang%3Anix+%22stateVersion+%3D+%5C%22unstable%5C%22%22&type=code)!), and [we don't even validate this](https://github.com/NixOS/nixpkgs/pull/351158)!

Oh dear.  Thanks for the information, though it's concerning the userbase commonly misunderstands `stateVersion`.

> **A warning does not suffice to prevent breakage**, especially if the user uses `switch` and the change already gets deployed.

That is another great point, I hadn't considered that most users may not evaluate (if not outright build) configurations prior to their deployment, *and* might be doing so remotely without a persistent means of access; using `nixos-rebuild switch --target-host ...` would fulfill both conditions (assuming SSH mux isn't configured)

As things stand, we cannot (yet) rely on `stateVersion` nor on warnings reaching the user prior to deployment; in principle, we could
- improve deployment tools such as `nixos-rebuild`, to prompt the user whether to continue (by default) if evaluation warnings were encountered ;
- validate `system.stateVersion` and work on better communicating to the userbase what it is and does.

As such, I don't think anymore that this changes make sense, now or in the near future.

Thank you though, @eclairevoyant and everyone else who engaged in an actual conversation about the topic, both for the insights, and for reminding me that this is what technical discourse can (and should) be, rather than letting a single actor affect my expectations and motivation to engage with the project  :heart:

---

> Moreover, IMO, _any_ behavior tied to stateVersion is inherently surprising, [...] We should be reducing use of this option, not adding to it, and lean towards https://en.wikipedia.org/wiki/Principle_of_least_astonishment.

I'm not sure this is the place to get into `stateVersion` in general, so I'll try to keep it short:  I very-much agree with you that least-astonishment is something to aim for, but breaking changes have some “intrinsic astonishment” (similar to intrinsic complexity) and the best we can do there is *defer* the point where the user encounters it.

Ignoring for a moment users who misuse `stateVersion`, the least-astonishing point to cause a breaking change, is when the user explicitely opts into it, which is what this mechanism provides.

Of course, that has to be balanced by the mechanism's cost, both in NixOS' implementation complexity, and in how surprising differences between multiple systems (with different `stateVersion`) can be, so overall I'd be in favor only gating “sufficiently surprising” changes behind `stateVersion`.
