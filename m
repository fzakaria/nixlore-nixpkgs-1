From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.whey: follow contributing guidelines
Date: Fri, 24 Jan 2025 12:47:57 +0000
Message-ID: <375956.c2612453663@nixpkgs.nixlore.dev>
In-Reply-To: <375956@nixpkgs.nixlore.dev>
References: <375956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375956#issuecomment-2612453663
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why champion a PR that you don't feel comfortable with?

see https://github.com/NixOS/nixpkgs/issues/299872



> Do you want to:
> a) improve the zoo of whey packages to 'follow contributor guidelines'
> or
> b) remove them altogether.

Either one.



> Let me point out that if you'd like me to spend my limited volunteer time
> working on a), I'd be much more motivated if you explained which
> contributing guidelines I've missed

* `meta.description` should follow https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes, i.e. no leading indefinite article no trailing period
* something like `pytestCheckHook` should be added to `nativeCheckInputs`, see https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-function
* `optional-dependencies` should be set if they're specified in `setup.py` or `pyproject.toml`
* `pythonImportsCheck` should be set

I'd also prefer if
* `meta.homepage` pointed to GitHub rather than PyPI (and I'd definitely request that change in a review)
* `fetchPypi` were replaced with `fetchFromGitHub` (see the xz disaster)

but that's my personal preference.

> Please stop making newish contributors feel unwelcome by calling their accepted contributions a 'mess'.

Your contribution is very welcome. I just don't understand why it wasn't reviewed properly.
