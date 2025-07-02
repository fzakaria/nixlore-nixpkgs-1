From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Wed, 02 Jul 2025 08:13:02 +0000
Message-ID: <421201.rc2179418303@nixpkgs.nixlore.dev>
In-Reply-To: <421201.rc2178473104@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev> <421201.rc2178473104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201#discussion_r2179418303
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -454,6 +454,23 @@ See the Nixpkgs manual for more details on [standard meta-attributes](https://ni
>  
>  Import From Derivation can be worked around in some cases by committing generated intermediate files to version control and reading those instead.
>  
> +## `overrideAttrs` and `overridePythonAttrs`
> +
> +Please do not introduce new uses of `overrideAttrs` or `overridePythonAttrs` in Nixpkgs.

This is also already addressed in the text, and it does not say to duplicate an entire expression:

> If you need a different version of a dependency, first try modifying your package to work with the version in Nixpkgs — it's often not very hard! — and if that's not possible, try to factor out a function that can build multiple versions of the package, including the main version.

I'm open to feedback on that advice though! I agree with Emily that it's not common for centralized version overrides of packages (as opposed to sneaky hidden overrides in leaf packages) to use overrideAttrs in the first place.  Again, if overridePythonAttrs is different, I'd be happy to exclude it and just address overrideAttrs for the time being.
