From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `strictDeps`
Date: Fri, 26 Dec 2025 14:09:38 +0000
Message-ID: <354949.rc2648295568@nixpkgs.nixlore.dev>
In-Reply-To: <354949.patch.cda3c8a1d54b@nixpkgs.nixlore.dev>
References: <354949@nixpkgs.nixlore.dev> <354949.patch.cda3c8a1d54b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354949#discussion_r2648295568
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -487,6 +487,14 @@ The propagated equivalent of `buildInputs`. This would be called `depsHostTarget
>  
>  The propagated equivalent of `depsTargetTarget`. This is prefixed for the same reason of alerting potential users.
>  
> +##### `strictDeps` {#var-stdenv-strictDeps}
> +
> +When using native compilation, `stdenv` is lenient towards incorrect placement of a dependency into one of the dependency lists described above. That means a dependency needed at runtime often works, even if it is only present in `nativeBuildInputs`. Vice-versa, dependencies containing binaries that need to be executed during the build will work even if they are only listed in `buildInputs`.
> +
> +While convenient for getting to a package quickly, this behavior can break cross-compilation. Adding `strictDeps = true` as a parameter to `mkDerivation` or any of its language specific wrappers disables this behavior.

For example, a package may provide both an executable used during compilation and a library linked to the output. Putting it in `buildInputs` and `nativeBuildInputs` during native compilation will not affect the results, so the problem may be ignored, but in cross-compilation there will be missing dependencies, because these two tasks require two packages with different architectures.

(Please rephrase it)
