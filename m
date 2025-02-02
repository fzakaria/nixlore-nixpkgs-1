From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.types.submodule: deprecate the submodule family
Date: Sun, 02 Feb 2025 03:18:18 +0000
Message-ID: <377718.c2629222971@nixpkgs.nixlore.dev>
In-Reply-To: <377718@nixpkgs.nixlore.dev>
References: <377718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377718#issuecomment-2629222971
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Problem: as described in #377575
> The following code behaves inconsistently.
> [...]
> While using the exact same code `submoduleWith` resolves the `imports`.

So, essentially we're just changing `submodule` to use `shorthandOnlyDefinesConfig`'s default (false) instead of arbitrarily setting it to true.

And renaming the option-type to a) draw attention to the semantic change and b) take the opportunity to improve its name.

Quoting [the manual](https://nixos.org/manual/nixos/unstable/#sec-option-types-submodule):

> Enabling this only has a benefit when the submodule defines an option named `config` or `options`.

So it always felt strange to me that it was enabled in `lib.submodule` and disabled by default in `lib.submoduleWith`...

> I would definitely block it on #334680 (records) anyway, because it provides a slightly better alternative for many submodules.

While they may solve similar problems in many cases, records and submodules (subconfigurations) are very different _tools_ in the _toolbox_, IMO. I don't know if I agree that records should block improving how submodules/configurations are dealt with?

> Arguably a submodule is not a module but a _configuration_, so I would suggest _subconfiguration_ if we were to rename it.

Agreed, if a little verbose.
