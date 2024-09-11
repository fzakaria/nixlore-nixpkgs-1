From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mypy fails to find/use types-Markdown package
Date: Wed, 11 Sep 2024 14:43:07 +0000
Message-ID: <341205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341205
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using `mypy` to check a Python file that includes `import markdown`, you get an error message stating `Library stubs not installed for "markdown"`, even when the stubs are installed.

### Steps To Reproduce

Run the following test script:

```bash
#!/usr/bin/env nix-shell
#!nix-shell --pure -i bash -p python3 mypy coreutils
set -euo pipefail
tmpdir="$(mktemp -dp.)"
printf 'Working in %s\n' "$tmpdir" >&2
cd "$tmpdir"
echo 'import markdown; print("Proving pip install successful")' >test.py
python3 -m venv venv
. venv/bin/activate
pip install markdown
pip install types-Markdown
python3 test.py >&2
mypy --strict test.py
```

### Expected behavior
The above should create a Python virtual environment in a temporary directory, install both the `markdown` and `types-Markdown` Python packages, then run `mypy` over the test file that attempts to do nothing other than import the markdown package. I'd expect it to produce a message saying the mypy test had succeeded, but instead I see an error stating the markdown stubs aren't installed and suggesting I install the `types-Markdown` package:

```console
$ ./test.sh
Working in ./tmp.7qSvCWeRy5
Collecting markdown
  Using cached Markdown-3.7-py3-none-any.whl.metadata (7.0 kB)
Using cached Markdown-3.7-py3-none-any.whl (106 kB)
Installing collected packages: markdown
Successfully installed markdown-3.7

[notice] A new release of pip is available: 24.0 -> 24.2
[notice] To update, run: pip install --upgrade pip
Collecting types-Markdown
  Using cached types_Markdown-3.7.0.20240822-py3-none-any.whl.metadata (1.8 kB)
Using cached types_Markdown-3.7.0.20240822-py3-none-any.whl (18 kB)
Installing collected packages: types-Markdown
Successfully installed types-Markdown-3.7.0.20240822

[notice] A new release of pip is available: 24.0 -> 24.2
[notice] To update, run: pip install --upgrade pip
Proving pip install successful
test.py:1: error: Library stubs not installed for "markdown"  [import-untyped]
test.py:1: note: Hint: "python3 -m pip install types-Markdown"
test.py:1: note: (or run "mypy --install-types" to install all missing stub packages)
test.py:1: note: See https://mypy.readthedocs.io/en/stable/running_mypy.html#missing-imports
Found 1 error in 1 file (checked 1 source file)
```

### Notify maintainers

Tagging the mypy maintainer, @lnl7, although I'm not sure whether this is a problem with mypy or somewhere else…

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.153.1-microsoft-standard-WSL2, NixOS, 24.05 (Uakari), 24.05.3444.cf05eeada35e`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixos-wsl"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341205
