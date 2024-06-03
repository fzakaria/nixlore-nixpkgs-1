From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/languages-frameworks/python: update
Date: Mon, 03 Jun 2024 23:04:51 +0000
Message-ID: <316591.rc1625145968@nixpkgs.nixlore.dev>
In-Reply-To: <316591.rc1623385563@nixpkgs.nixlore.dev>
References: <316591@nixpkgs.nixlore.dev> <316591.rc1623385563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316591#discussion_r1625145968
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1929,16 +1931,15 @@ Both are also exported in `nix-shell`.
> [...]
>  Source distributions (`sdist`) often include test files, but not always.
>  
> -By default the command `python setup.py test` is run as part of the
> -[`checkPhase`](#ssec-check-phase), but often it is necessary to pass a custom [`checkPhase`](#ssec-check-phase). An
> -example of such a situation is when `py.test` is used.
> +Previously, by default the command `python setup.py test` is run as part of the
> +[`checkPhase`](#ssec-check-phase), but now it is necessary to pass a custom [`checkPhase`](#ssec-check-phase).
> +In almost all cases, `pytestCheckHook` is used.

This is how I understand the current state:

> By default the `checkPhase` executes the deprecated `python setup.py test` command.

This is the status quo, tests will still try to run `python setup.py test`, when no hook is given. We *could* however change that in a huge treewide change.

> The best practice today is to pass a test hook (e.g. `pytestCheckHook`, `unittestCheckHook`) into `nativeCheckInputs`. This will reconfigure the `checkPhase` to make use of that particular test framework. Occasionaly packages don't make use of a common test framework, which may then require a custom `checkPhase`.
