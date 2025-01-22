From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Wed, 22 Jan 2025 19:59:50 +0000
Message-ID: <372170.c2608149048@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-2608149048
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c We could make it a convention to put config file stuff in a separate module that doesn't have any process-related options or definitions. This module is then responsible for declaring options like `settings` and `configFile`. Definitions for `settings` would be minimal, and `configFile` defaults to the generated file containing the `settings`.
This way you can `evalModules` or `imports` it separately and use it basically like a function from `settings` to `configFile`.

The main module imports the config file module and adds a generic `process` definition and/or supervisor-specific definitions, depending which one they're loaded into using `(options?some.attr.path)` or something fancier.

We don't have something for symlinked config files yet ("`etc/`"), but that would just mean that instead of `configFile` it's a standard option with different semantics.

-----

> > `app`

Having second thoughts.
- weird (it's like the early 00's idea of app?)
- not related to flake `apps`
- feels like it adds significant noise
- does not seem to enable generic code to use it or anything
- @7c6f434c's use case does not involve generic code that works for more than one service at a time, it seems
