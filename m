From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Wed, 12 Mar 2025 12:37:33 +0000
Message-ID: <386513.rc1991408999@nixpkgs.nixlore.dev>
In-Reply-To: <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1991408999
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1272,54 +1250,43 @@ when a package may need many items disabled to run the test suite.
> [...]
> -This is especially useful when tests need to be conditionally disabled,
> -for example:
> +`pytestCheckHook` recognizes the following attributes/variables to include/whitelist tests and to exclude/blacklist tests:
> +
> +- `enabledTestPaths` and `disabledTestPaths`: to specify path globs (files or directories) or test items.
> +- `enabledTests` and `disabledTests`: to specify keywords for class names or test method names.
> +- `enabledTestMarks` and `disabledTestMarks`: to specify test marks.
> +

```suggestion

  "enabled" attributes define a whitelist of tests to run, while "disabled" attributes define a blacklist of tests that will not be run.
  If the whitelist is empty, it is ignored and only the blacklist is considered.
  If a test matches both the whitelist and blacklist, it is not run.

```
