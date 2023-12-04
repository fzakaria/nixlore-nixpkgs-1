From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add contribution guidelines
Date: Mon, 04 Dec 2023 19:32:23 +0000
Message-ID: <272083.rc1414393795@nixpkgs.nixlore.dev>
In-Reply-To: <272083.patch.395fc06431dd@nixpkgs.nixlore.dev>
References: <272083@nixpkgs.nixlore.dev> <272083.patch.395fc06431dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272083#discussion_r1414393795
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -36,6 +36,24 @@ The [module system](https://nixos.org/manual/nixpkgs/#module-system) spans multi
> [...]
> +- Single PR: Don't have multiple changes in one PR, instead split it up
> +- Interface naming: Check that the name of the functions/attributes makes sense
> +  - Names should be as self-explanatory as possible
> +  - Names should be as consistent as possible with the rest of `lib`
> +  - If there's no obvious best name, include the alternatives you considered
> +- Documentation: Update the reference documentation to reflect the change
> +  - Add links to related functions
> +- Tests: Add reasonable test coverage for the change

What do we consider reasonable? Can we provide a rule of thumb?
Some recommendations I would suggest:

```suggestion
- Tests: Add good test coverage for the change
  - For each parameter, test edge cases of the types such as empty values.
  - Look for tricky inputs, to a reasonable degree. For example: a string with a string context (e.g. adding some file to the store), or a path value that points to a non-existing path if that should be accepted.
  - Make sure to cover all code paths, except perhaps assertions that relate to internal invariants, as those may be impossible to trigger.
  - We don't require checks on error messages for files tested by test suites that don't support this. For new error messages in the module system, we do.
```
