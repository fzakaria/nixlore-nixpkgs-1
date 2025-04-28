From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{exchange-calendars,pyluach}: init
Date: Mon, 28 Apr 2025 17:46:00 +0000
Message-ID: <387403.r2800131919@nixpkgs.nixlore.dev>
In-Reply-To: <387403@nixpkgs.nixlore.dev>
References: <387403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387403#pullrequestreview-2800131919
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There are a few things you should fix in this:
* Use `dependencies`/`build-system` instead of the older equivalents [1]
* Use `pyproject = true;` instead of `format = "pyproject";` [1]
* If only some checks fail, you should rather just deactivate those instead of setting `doCheck = false;` [2]
* For python packages you can use `pythonImportsCheck` [3]
* You should prefer `tag` over `rev` if possible [4]
* Using `hash` over `sha256` is also more common
* If you use values again (such as `version` in this case) you should use `rec` or the `finalAttrs` pattern if available (which it isn't for `buildPythonPackage` yet afaik)
* `python-packages.nix` should stay sorted as much as possible.

Feel free to ask for clarification should you not understand any of my points.

[1]: https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-parameters
[2]: https://nixos.org/manual/nixpkgs/unstable/#using-pytestcheckhook
[3]: https://nixos.org/manual/nixpkgs/unstable/#using-pythonimportscheck
[4]: https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub
