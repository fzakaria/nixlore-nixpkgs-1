From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: add overriding methods
Date: Fri, 04 Jul 2025 13:18:42 +0000
Message-ID: <421480.rc2185362198@nixpkgs.nixlore.dev>
In-Reply-To: <421480.rc2182226968@nixpkgs.nixlore.dev>
References: <421480@nixpkgs.nixlore.dev> <421480.rc2182226968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421480#discussion_r2185362198
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -275,6 +275,24 @@ added using the parameter `extraPythonPackages`. For example, you could add
> [...]
>  In that case, `numpy` is chosen from the generic `python3Packages`.
>  
> +## Overriding a test {#sec-override-nixos-test}
> +
> +The NixOS test framework returns tests with multiple overriding methods.
> +
> +`overrideTestDerivation` *function*
> +:   Applies `overrideAttrs` of the [test](#test-opt-test) derivation.

I'd consider the test to be more than just the `test` derivation, so `overrideAttrs` did not seem sufficiently descriptive to me. "Attrs" could be interpreted as any of the [test options](https://nixos.org/manual/nixos/stable/#sec-test-options-reference), and that would be reasonable, because those are the attributes using which the test is authored.
