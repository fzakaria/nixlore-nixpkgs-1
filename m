From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 11:45:12 +0000
Message-ID: <347194.rc1818070431@nixpkgs.nixlore.dev>
In-Reply-To: <347194.r2397506555@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.r2397506555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818070431
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -37,6 +37,15 @@
> [...]
> +
> +  The representation of the flags attributes as shell/environment variables for most Python building setup hooks are the same as `stdenv.mkDerivation` and other build helpers -- they are space-separated environment variables when `__structuredAttrs = false` and Bash arrays when `__structuredAttrs = true`, and are concatenated to the command without Bash-evaluation. Still, several exceptions exist due to histrical reasons and compatibility purposes:
> +
> +  - `pytestFlagsArrays` for `pytestCheckHook` and `unittestFlagsArray` for `unittestCheckHook`:
> +    `builtins.derivaiton` converts them to space-separated environment variables when `__structuredAttrs = false`, but they were mistakenly used as Bash arrays in all other parts of Nixpkgs due to their naming. After this refaction, they are transparently converted to Bash arrays when the setup hooks get sourced.
> +
> +  - `pytestCheckHook`, `setuptoolsBuildHook` and `unittestCheckHook` Bash-evaluated the command string before execution, and a lot of packages and build helpers (ab)used  this behaviour to quote space-containing flags and to refer to other Bash variables. - A new display-manager `services.displayManager.ly` was added. This refaction preserves this behavior (using the `declare` Bash command) only when `__structuredAttrs = false`.
> +

Just some spell-checking etc., have not thought about the content of this, yet:

```suggestion
- `buildPythonPackage` and `buildPythonApplication` now supports both `__structuredAttrs = true` and `__structuredAttrs = false`.

  The representation of the flags attributes as shell/environment variables for most Python building setup hooks are the same as `stdenv.mkDerivation` and other build helpers -- they are space-separated environment variables when `__structuredAttrs = false` and Bash arrays when `__structuredAttrs = true`, and are concatenated to the command without Bash-evaluation. Still, several exceptions exist due to historical reasons and compatibility purposes:

  - `pytestFlagsArrays` for `pytestCheckHook` and `unittestFlagsArray` for `unittestCheckHook`:
    `builtins.derivation` converts them to space-separated environment variables when `__structuredAttrs = false`, but they were mistakenly used as Bash arrays in all other parts of nixpkgs due to their naming. After this refactor, they are transparently converted to Bash arrays when the setup hooks get sourced.

  - `pytestCheckHook`, `setuptoolsBuildHook` and `unittestCheckHook` Bash-evaluated the command string before execution, and a lot of packages and build helpers (ab)used  this behavior to quote space-containing flags and to refer to other Bash variables. This refactor preserves this behavior (using the `declare` Bash command) only when `__structuredAttrs = false`.

```

Some notes:
- We haven't mentioned structuredAttrs support for other setup hooks in the release notes. Should we mention python explicitly? Or rather mention a "all setup hooks now support structuredAttrs" or so when we are done with all of them?
- I doubt that we will be able to pull this off for 24.11, so this will become a merge conflict only anyway.
- Most of the explanation talks about "this is a refactor, no changes". If that's the case, I think the release notes are the wrong place to put this - this is actually much better off in a commit explain to reason about the changes here?
