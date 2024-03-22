From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix module options should no longer be lazily evaluated alongside a user's configuration.
Date: Fri, 22 Mar 2024 20:30:24 +0000
Message-ID: <297749.c2015862375@nixpkgs.nixlore.dev>
In-Reply-To: <297749@nixpkgs.nixlore.dev>
References: <297749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297749#issuecomment-2015862375
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the `options` field is lazily evaluated

This is somewhat necessary, but there's other things we can do about it.

> LSP and it does _**not**_ **support completing flake outputs**.

Might be worth looking into nixd. It does require a bit of configuration.

> `with lib;` [...] `with options;`

Not to take away from the tragic UX - disallowing nested `with` is the more feasible solution. I never use it, except when writing expressions on the command line.

> The `--show-trace` was only detrimental as it only filled my console

It contains valuable information, as also pointed out by @nbp, but hidden in plain sight. It's time to implement
- https://github.com/NixOS/nix/issues/7553.

------------

> the module is most likely embedded directly as argument of the `evalModules` function, otherwise it would have a synthetic name. This can probably be refined into `<evalModules.modules>.n`. (cc @roberth )

`<unknown-file>` is compared to in a couple of places, so this isn't entirely trivial, but well within reach, I'd expect.

> In this particular case the problem is that the module is not a file path

Our collective fault for not providing good documentation, if any.

> One way to add determinism in NixOS modules is to add `_module.check = true;`,

This is already the default, but isn't nearly as strict as you seem to expect, yet it is not lazy enough, as you've mentioned.

Another possible check is to generate documentation. This is something you want to work anyway, and it needs to see all the options. In effect this also checks the syntax.
