From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 16 Aug 2024 10:47:48 +0000
Message-ID: <287852.rc1719683391@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc1717088784@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc1717088784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1719683391
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/factor.section.md b/doc/languages-frameworks/factor.section.md
> @@ -0,0 +1,187 @@
> [...]
> +image.
> +
> +As per factor convention, your vocabulary `foo.factor` must be in a directory of
> +the same name in addition to one of the previously mentioned vocabulary roots,
> +e.g. `extra/foo/foo.factor`.
> +
> +All extra factor vocabularies reside in
> +`pkgs/development/compilers/factor-lang/scope.nix`.

I have yet to gain prior experience with Factor and need to familiarize myself with it. When I started reviewing this PR, I searched the Internet for information. Please let me know if I need to include some of the concepts.

The article [Creating a vocabulary for your first program](https://docs.factorcode.org/content/article-first-program-start.html) from the [Factor handbook](https://docs.factorcode.org/content/article-handbook.html) states that a vocabulary could either sit inside the source tree of the program that uses it or stays outside the source tree. The article [Working with code outside of the Factor source tree](https://docs.factorcode.org/content/article-add-vocab-roots.html) then suggests that an out-of-tree vocabulary could be injected either through the environment variable `FATOR_ROOTS` (with a comma-separated `PATH`-like structure) or by using the `-roots` compiler flag.

In my experience, Nix packages inject dependencies in three ways:
-   Include them in a list and pass them to an attribute. It is generally `buildInputs` and `nativeBuildInputs`, but language-specific build helpers could provide their own (e.g., the `dependencies` and `build-system` of `buildPythonPackage`).
-   Vendoring them through a single IFD. For example, `buildGoModule` makes a fixed-output derivation `goModules` containing all the downloaded Go modules listed in `go.mod`, and the hash of such FOD is specified through `vendorHash`. `buildRustPackage` also uses a similar strategy.
-   Feed the dependency list to a command-line utility to generate Nix expressions containing all dependencies. This is what most of the `*2nix` projects do. It allows each dependency to be fetched as a separate FOD, but the package would come with a sizeable auto-generated code that would be hard to review manually.

`mkFactorApplication` seems to take the first approach, but I have yet to figure out which attribute it uses to accept the dependencies.

Could you show us an example of how to package a Factor vocabulary as a derivation in the manual? For example, the application [painter](https://github.com/Capital-EX/painter) depends on a vocabulary [bresenham](https://github.com/Capital-EX/bresenham). How do we include `bresenham` when packaging `painter`?
