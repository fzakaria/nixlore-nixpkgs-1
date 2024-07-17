From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.13.2 -> 1.14.0
Date: Wed, 17 Jul 2024 16:10:33 +0000
Message-ID: <327958.c2233688552@nixpkgs.nixlore.dev>
In-Reply-To: <327958@nixpkgs.nixlore.dev>
References: <327958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327958#issuecomment-2233688552
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test:
```
 cat << EOF > test.py; ./result/bin/basedpyright --version; ./result/bin/basedpyright test.py
import sys

if sys.platform == "win32":
    a = "a" + 1

print(3)
noprint(3)

EOF
```
Outputs:
```
basedpyright 1.14.0
based on pyright 1.1.372
/run/mount/vm/projects/nixpkgs/test.py
  /run/mount/vm/projects/nixpkgs/test.py:4:5 - error: Type of "a" is unknown (reportUnknownVariableType)
  /run/mount/vm/projects/nixpkgs/test.py:4:9 - error: Operator "+" not supported for types "Literal['a']" and "Literal[1]" (reportOperatorIssue)
  /run/mount/vm/projects/nixpkgs/test.py:7:1 - error: "noprint" is not defined (reportUndefinedVariable)
3 errors, 0 warnings, 0 notes
```
Includes fixes in #324592
