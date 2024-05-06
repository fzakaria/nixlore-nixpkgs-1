From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] criterion: 2.4.1 -> 2.4.2, add maintainer, migrate by-name, add version check
Date: Mon, 06 May 2024 17:04:34 +0000
Message-ID: <308951.rc1591310971@nixpkgs.nixlore.dev>
In-Reply-To: <308951.rc1590014284@nixpkgs.nixlore.dev>
References: <308951@nixpkgs.nixlore.dev> <308951.rc1590014284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308951#discussion_r1591310971
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/criterion/package.nix b/pkgs/by-name/cr/criterion/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +  outputs = [
> +    "dev"
> +    "out"
> +  ];
> +
> +  passthru.tests = {
> +    version =

>     * see: [criterion: 2.4.1 -> 2.4.2, add maintainer, migrate by-name, add version check #308951 (comment)](https://github.com/NixOS/nixpkgs/pull/308951#discussion_r1589924732)

Indeed a NixOS test is too heavy to test a package. NixOS tests are better suited for testing NixOS modules.

> Other derivation doesn't seem to follow this logic:
> 
>     * [packages with `passthru.tests.version`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20passthru.tests.version&type=code)

Many of the examples cited are using templates, especially version tests. Since many programs have a flag to emit their version, it is natural to create a template for them.
It does not mean that custom testing scripts/expressions can't or shouldn't be created.

Think in e.g. update scripts. There are many templates for update scripts, and indeed they cover a lot of the Nixpkgs packages.
Nonetheless, there are also many custom scripts (like the binary-only releases for Brave browser).

Since you are creating a package to execute a test, it is natural to transplant this package to a separate file.

> Please clarify what you mean by a "full custom test". Do you mean writing a lambda function to generate test derivations?

This is not needed. Transplanting the test derivation to a separate file and calling it via `callPackage` suffices.
An approximated example can be seen at elvish expression:
https://github.com/NixOS/nixpkgs/tree/9672bdfc29e4a275c4230f0aaf51bb5e1c907b1f/pkgs/by-name/el/elvish
