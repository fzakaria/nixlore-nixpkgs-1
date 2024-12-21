From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sat, 21 Dec 2024 12:02:20 +0000
Message-ID: <347194.rc1894612102@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1894605823@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1894605823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1894612102
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -184,7 +184,15 @@ following are specific to `buildPythonPackage`:
> [...]
> -  `makeWrapperArgs = ["--set FOO BAR" "--set BAZ QUX"]`.
> +  `makeWrapperArgs = ["--set" "FOO" "BAR" "--set" "BAZ" "QUX"]`.
> +
> +  ::: {.note}
> +  When `__structuredAttrs = false`, the attribute `makeWrapperArgs` is passed as a space-separated string to the build script. Developers should use `prependToVar` or `appendToVar` to add arguments to it in build phases, or use `__structuredAttrs = true` to ensure that `makeWrapperArgs` is passed as a Bash array.
> +
> +  For compatibility purposes,
> +  when `makeWrapperArgs` is passed as an IFS-separated string to the build script, the string content is Bash-expanded before concatenated into the `wrapProgram` command. Still, developers should not rely on such behaviours, but use `__structuredAttrs = true` to specify flags containing spaces (e.g. `makeWrapperArgs = [ "--set" "GREETING" "Hello, world!" ]`), or use -pre and -post phases to specify flags with Bash-expansions (e.g. `preFixup = ''makeWrapperArgs+=(--prefix PATH : "$SOME_PATH")`'').

> The first paragraph talks about a "space separated string", while the second talks about "IFS-separated".

Yes, we should unify them.

> Maybe it would be better to refer to "structuredAttrs = false" in the second paragraph instead?

"`__structuredAttrs = false`" and "`makeWrapperArg` being specified as an IFS-separated string" is semantically different. In current Nixpkgs, `buildPython*`'s `makeWrapperArg` is often specified as an array in the phases and hooks, whereas all those packages are effective `__structuredAttrs = false.` This may require a tree-wide fix in the long run.
