From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: add overriding methods
Date: Fri, 04 Jul 2025 15:07:01 +0000
Message-ID: <421480.rc2185598921@nixpkgs.nixlore.dev>
In-Reply-To: <421480.patch.f2b3aeb38376@nixpkgs.nixlore.dev>
References: <421480@nixpkgs.nixlore.dev> <421480.patch.f2b3aeb38376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421480#discussion_r2185598921
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -275,6 +275,31 @@ added using the parameter `extraPythonPackages`. For example, you could add
> [...]
> +    :   An extension function, e.g. `finalAttrs: prevAttrs: { /* … */ }`, the result of which is passed to [`mkDerivation`](https://nixos.org/manual/nixpkgs/stable/#sec-using-stdenv).
> +        Just as with `overrideAttrs`, an abbreviated form can be used, e.g. `prevAttrs: { /* … */ }` or even `{ /* … */ }`.
> +        See [`lib.extends`](https://nixos.org/manual/nixpkgs/stable/#function-library-lib.fixedPoints.extends).
> +
> +`extend { modules = ` *modules* `; specialArgs = ` *specialArgs* `; }`
> +:   Adds new `nixosTest` modules and/or module arguments to the test, which are evaluated together with the existing modules and [built-in options](#sec-test-options-reference).
> +
> +    If you're only looking to extend the _NixOS_ configurations of the test, and not something else about the test, you may use the `extendNixOS` convenience function instead.

Nit:

Technically, this doesn't exist in the first commit, yet, but only in the second, so would have to be added there.

(not blocking for me, though)
