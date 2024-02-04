From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.{flufl-lock,flufl-i18n}: rename from flufl_lock,flufl_i18n
Date: Sun, 04 Feb 2024 02:00:45 +0000
Message-ID: <285868.rc1477162241@nixpkgs.nixlore.dev>
In-Reply-To: <285868.rc1477136855@nixpkgs.nixlore.dev>
References: <285868@nixpkgs.nixlore.dev> <285868.rc1477136855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285868#discussion_r1477162241
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flufl/bounce.nix b/pkgs/development/python-modules/flufl/bounce.nix
> @@ -1,14 +1,49 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "flufl.bounce"
> +  ];
> +
> +  pythonNamespaces = [
> +    "flufl"
> +  ];

> It wasn't very information dense before

This is because it is too legacy to package.

Regarding `pythonNamespaces`, flufl [still has the legacy namespaces](https://gitlab.com/warsaw/flufl.bounce/-/blob/4.0/setup.py?ref_type=tags#L12) which are [no longer recommended](https://packaging.python.org/en/latest/guides/packaging-namespace-packages/#pkg-resources-style-namespace-packages).
We need to set pythonNamespaces to package them correctly.
The namespace package is quite tricky and [has blocked sphinx updates for a long time](https://github.com/NixOS/nixpkgs/pull/259350). 

Regarding `pyproject`, we [should no longer use legacy hooks](https://packaging.python.org/en/latest/discussions/setup-py-deprecated/) like `setuptoolsBuildHook`.
We can build it in a modern way by setting `pyproject = true`.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters

Regarding `checkPhase`, [previously, `setup.py test` was executed implicitly](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#how-to-provide-automatic-tests-to-python-packages-automatic-tests), so we only needed to add the necessary dependencies to `checkInputs` (now `nativeCheckInputs` is recommended).
However, as explained in the pyproject section, the command `setup.py test` should no longer be used. And this command is never called if `pyproject = true` is set.
https://github.com/NixOS/nixpkgs/blob/7057cc800bd132fc9b13d6be23dbe788632ef807/pkgs/development/interpreters/python/mk-python-derivation.nix#L277-L282

So we need to explicitly pass `pytestCheckHook`.
`pythonImportsCheck` should also be added to all packages as an almost no-cost smoke test, but it would be especially useful for packages that use namespaces like this.

Regarding `meta`, I don't know about the old days, but it should be recommended to set meta now. (Sorry, I could not find the document.)
I don't think it's a proper package if it doesn't even indicate license.
