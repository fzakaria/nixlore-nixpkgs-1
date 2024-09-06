From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Doc/importNpmLock: general improvements
Date: Fri, 06 Sep 2024 09:00:21 +0000
Message-ID: <340019.rc1746752785@nixpkgs.nixlore.dev>
In-Reply-To: <340019.patch.19c2107c4576@nixpkgs.nixlore.dev>
References: <340019@nixpkgs.nixlore.dev> <340019.patch.19c2107c4576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340019#discussion_r1746752785
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -258,26 +258,38 @@ It returns a derivation with all `package-lock.json` dependencies downloaded int
> [...]
>  
> +The `importNpmLock` function is a simpler and more convenient alternative to `fetchNpmDeps` for managing NPM dependencies in Nix. Unlike `fetchNpmDeps`, there is no need to specify a `hash` when using `importNpmLock`. This function relies entirely on the integrity hashes already present in the `package-lock.json` file.
> +
> +Here's what `importNpmLock` does:
> +
> +- It processes the `package.json` and `package-lock.json` files from your NPM project.
> +- It replaces the dependency references in these files with paths to the Nix store.
> +- It allows you to customize how each dependency is fetched. See argument: `fetcherOpts`.

This should be the first sentence paragraph.

```suggestion
Replace the npm dependency references in `package.json` and `package-lock.json` with paths to the Nix store.
How each dependency is fetched can be customized with the `fetcherOpts` argument.
```

Although "The X function..." is used everywhere in this section, I really don't think it's a good pattern. It's pretty much an empty phrase because the context is immediately clear from the heading.
