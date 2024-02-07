From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mkdocs-git-revision-date-localized-plugin: 1.2.1 -> 1.2.2
Date: Wed, 07 Feb 2024 22:13:49 +0000
Message-ID: <275713.c1933024956@nixpkgs.nixlore.dev>
In-Reply-To: <275713@nixpkgs.nixlore.dev>
References: <275713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275713#issuecomment-1933024956
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~This seems to have broken the build for me.~ The breaking change upstream was introduced in v1.2.1.

https://github.com/NixOS/nixpkgs/pull/287073
```
λ nix build .#python3Packages.mkdocs-git-revision-date-localized-plugin
error: builder for '/nix/store/x42cx3pfbghmrljg6pnl4m99aivv0l6g-python3.11-mkdocs-git-revision-date-localized-plugin-1.2.2.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/w4fvvhkzb0ssv0fw5j34pw09f0qw84w8-python3-3.11.7/lib/python3.11/importlib/__init__.py:126: in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       > tests/test_dates.py:3: in <module>
       >     from babel.dates import get_timezone
       > E   ModuleNotFoundError: No module named 'babel'
       > =========================== short test summary info ============================
       > ERROR tests/test_dates.py
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > =============================== 1 error in 0.05s ===============================
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 1582: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/x42cx3pfbghmrljg6pnl4m99aivv0l6g-python3.11-mkdocs-git-revision-date-localized-plugin-1.2.2.drv'.
```
