From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: refactoring of `package` option
Date: Sun, 26 Nov 2023 12:59:32 +0000
Message-ID: <267261.c1826778245@nixpkgs.nixlore.dev>
In-Reply-To: <267261@nixpkgs.nixlore.dev>
References: <267261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267261#issuecomment-1826778245
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Is there a way we can extend the tests to cover the changed behavior/catch different behaviors on future changes early?

To be honest, it's not clear to me what kind of test extension you're expecting. Previously we could set the following for the `package` option:

- `null` to disable the package and install it using Home Manager.
- some package, in which case some options will be ignored. Now it's already all options because #259066 was reverted, but that hadn't happened yet when I was working on this PR.
- or leave the default, then the hardcoded `pkgs.sway` inside will be overridden according to the module options.

Nothing will change with these changes. It's just that instead of hardcoded `pkgs.sway`, a check is added to see if the package can be overridden, and if it can, we do it. What exactly can we add here for testing? Another machine with `swayfx` package and check that the options are successfully applied?

> * Would it be an option to change the package-option and check if the package supports these overrides and then provide them on the go if the user changes the package?

If I understand your question correctly, that is exactly what I am doing here. If a user sets a package in the `programs.sway.package` option that has an `override` attribute with the options we need, then that package will be used with overrides according to the other module options.
