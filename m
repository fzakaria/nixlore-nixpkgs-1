From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: add overriding methods
Date: Thu, 03 Jul 2025 08:55:25 +0000
Message-ID: <421480.rc2182241755@nixpkgs.nixlore.dev>
In-Reply-To: <421480.patch.f2b3aeb38376@nixpkgs.nixlore.dev>
References: <421480@nixpkgs.nixlore.dev> <421480.patch.f2b3aeb38376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421480#discussion_r2182241755
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -282,6 +282,29 @@ The NixOS test framework returns tests with multiple overriding methods.
>  `overrideTestDerivation` *function*
>  :   Applies `overrideAttrs` of the [test](#test-opt-test) derivation.
>  
> +`extendNixOS { modules = ` *module* `; specialArgs = ` *specialArgs* `; }`
> +:   Evaluates the test with additional NixOS modules and/or arguments.

I think this `modules` needs to be `module` in the first line. And the second line seems to be wrong, too. This also highlights that the arguments are not described/documented separately as in the `.extend` function docs.

It took me quite a while to understand the difference between `.extend` and `.extendNixOS` - maybe a sentence contrasting the two explicitly would help?
