From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Doc/importNpmLock: general improvements
Date: Fri, 06 Sep 2024 08:51:05 +0000
Message-ID: <340019.rc1746738745@nixpkgs.nixlore.dev>
In-Reply-To: <340019.patch.19c2107c4576@nixpkgs.nixlore.dev>
References: <340019@nixpkgs.nixlore.dev> <340019.patch.19c2107c4576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340019#discussion_r1746738745
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -258,26 +258,38 @@ It returns a derivation with all `package-lock.json` dependencies downloaded int
>  
>  #### importNpmLock {#javascript-buildNpmPackage-importNpmLock}
>  
> +The `importNpmLock` function is a simpler and more convenient alternative to `fetchNpmDeps` for managing NPM dependencies in Nix. Unlike `fetchNpmDeps`, there is no need to specify a `hash` when using `importNpmLock`. This function relies entirely on the integrity hashes already present in the `package-lock.json` file.

Use npm's own capitalisation. [One sentence per line](https://www.explainxkcd.com/wiki/index.php/1285:_Third_Way) (smaller suggestion diffs). "This" is ambiguous, even if the context hints at that "this" is the function we're currently documenting.

```suggestion
This is simpler and more convenient alternative to [`fetchNpmDeps`](#javascript-buildNpmPackage-fetchNpmDeps) for managing npm dependencies in Nix.
Unlike with `fetchNpmDeps`, there is no need to specify a `hash` when using `importNpmLock`.
`importNpmLock` relies entirely on the integrity hashes already present in the `package-lock.json` file.
```

This paragraph should better come after saying what the function does. The comparison to something else seems to be of lower priority in reference documentation. If this were a news article, you'd say that this is a better alternative, but here we should focus on the thing itself first, and only then give pointers to contextual information.
