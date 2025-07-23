From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Errormessage in CI is not very helpful when trying to use an alias
Date: Wed, 23 Jul 2025 13:28:23 +0000
Message-ID: <264453.c3108425294@nixpkgs.nixlore.dev>
In-Reply-To: <264453@nixpkgs.nixlore.dev>
References: <264453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264453#issuecomment-3108425294
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see multiple angles from which this can be taken:
- We could add a warning / error to `callPackage` when it encounters a function arg that is an attr in `aliases.nix`. Probably too much cost for evaluation.
- We could add a warning to *every* alias, when it is used. This might be annoying, because some aliases are really that - aliases to still be used (?).
- We could try to `//` the aliases onto the `pkgs` returned as the top-level package set at the end, before returning it to the caller. What I mean is, that these aliases would **never** be available in `pkgs` *from within nixpkgs*, but only from the CLI / importing `nixpkgs`. This is potentially problematic, because the `pkgs` returned by `import <nixpkgs>` and the `pkgs` *inside* it (for example passed via `callPackage` wouldn't be the same anymore. This approach would result in errors at an earlier stage, aka when writing these expressions - even when you evaluate them with aliases turned on, they'd still fail.

Any other ideas?
