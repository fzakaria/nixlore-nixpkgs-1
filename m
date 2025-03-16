From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Sun, 16 Mar 2025 17:23:50 +0000
Message-ID: <386513.rc1997666394@nixpkgs.nixlore.dev>
In-Reply-To: <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1997666394
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1272,34 +1250,105 @@ when a package may need many items disabled to run the test suite.
> [...]
> +The `<enabled/disabled>Tests` and `<enabled/disabled>TestMarks` attribute pairs
> +form a logical expression `((included_element1) or (included_element2)) and not (excluded_element1) and not (excluded_element2)`
> +which will be passed to pytest's `-k` and `-m` flags respectively.
> +With `__structuredAttrs = true` enabled, they additionally support sub-expressions.
> +
> +For example,
> +the following `disabledTests` specification excludes test items like
> +`TestFoo::test_bar_functionality`:

```suggestion
For example, you could disable test items like `TestFoo::test_bar_functionality`
by disabling tests that match both `"Foo"` **and** `"bar"`:
```
