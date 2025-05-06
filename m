From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ssh: disable `authorizedKeysInHomedir` by default (v2)
Date: Tue, 06 May 2025 15:38:00 +0000
Message-ID: <350097.c2855056004@nixpkgs.nixlore.dev>
In-Reply-To: <350097@nixpkgs.nixlore.dev>
References: <350097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350097#issuecomment-2855056004
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> many (if not most) configuration management systems will remove `authorized_keys` entries they do not manage. (by default)

Examples?

EDIT: or maybe the examples are not so important, because not everyone has the same mental model here. Personally I would expect the behavior to follow documentation, and most apps even on NixOS, even if they are declaratively configured at the system-level, still allow ad-hoc configuration at the user-level, which conforms with documentation for apps that read both system and user config.

> The change is gated on stateVersion, it's okay.

No, it's not. We have 4 different ways to warn people to not change stateVersion, yet _they do so, constantly_. The people discussing here know better, but the average user does not. I've seen people even set really absurd values like `"unstable"` very often (I can find 174 people on github who [did exactly this](https://github.com/search?q=lang%3Anix+%22stateVersion+%3D+%5C%22unstable%5C%22%22&type=code)!), and [we don't even validate this](https://github.com/NixOS/nixpkgs/pull/351158)!

Moreover, IMO, _any_ behavior tied to stateVersion is inherently surprising, particularly behavior that risks locking people out of their system. We should be reducing use of this option, not adding to it, and lean towards https://en.wikipedia.org/wiki/Principle_of_least_astonishment.

Also, given the sad state of secrets management within the ecosystem, I do see many users use non-declarative methods. **A warning does not suffice** to prevent breakage, especially if the user uses `switch` and the change already gets deployed.

I am therefore also against this change as it stands.

_If_ we really want to change the default, rather than defaulting to any value, I would be more in favor of an option that forces the user to explicitly set true or false, and errors _with a clear explanation_ if unset. (Or equivalently, have the type as `nullOr bool`, and default to null, whatever evals properly I guess.) Then no one is surprised in either direction, even if they are annoyed once by the error.

PS: I am also against self-merges, unless it's catastrophic - on the level of infra breaking - if a PR isn't getting merged (and by that point, surely someone else would notice and merge the PR anyway).
