From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: init at 1.12.3
Date: Thu, 23 May 2024 10:35:28 +0000
Message-ID: <308503.c2126778949@nixpkgs.nixlore.dev>
In-Reply-To: <308503@nixpkgs.nixlore.dev>
References: <308503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308503#issuecomment-2126778949
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 1.12.3 released yesterday:

Changelog:

> update upstream pyright version to 1.1.364 by @DetachHead in https://github.com/DetachHead/basedpyright/pull/375
>     fix Any being coloured as a variable instead of a type by @DetachHead in https://github.com/DetachHead/basedpyright/pull/373
>     documentation enhancements
>         new URL: https://docs.basedpyright.com/
>         explain how to use the CLI & language server from pypi and make it clear that many of the IDE plugins require them to be installed by @DetachHead in https://github.com/DetachHead/basedpyright/pull/366
>         Improve Neovim installation instructions by @baco in https://github.com/DetachHead/basedpyright/pull/368

Full Changelog: https://github.com/DetachHead/basedpyright/compare/v1.12.2...v1.12.3

Testing it in a shell with `nix shell .#basedpyright -L`.

Copy & paste command:
```bash
cat << EOF > test.py; basedpyright --version; basedpyright test.py
import sys

if sys.platform == "win32":
    a = "a" + 1
EOF
```
Output:
```
basedpyright 1.12.3
based on pyright 1.1.364
/home/kiike/projects/nixpkgs/test.py
  /home/kiike/projects/nixpkgs/test.py:4:5 - error: Type of "a" is unknown (reportUnknownVariableType)
  /home/kiike/projects/nixpkgs/test.py:4:9 - error: Operator "+" not supported for types "Literal['a']" and "Literal[1]" (reportOperatorIssue)
2 errors, 0 warnings, 0 notes
```
