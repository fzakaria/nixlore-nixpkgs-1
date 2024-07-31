From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.15.0 -> 1.15.1
Date: Wed, 31 Jul 2024 16:57:30 +0000
Message-ID: <331316.r2210693909@nixpkgs.nixlore.dev>
In-Reply-To: <331316@nixpkgs.nixlore.dev>
References: <331316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331316#pullrequestreview-2210693909
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
cat << EOF > /tmp/test.py; ./basedpyright --version; ./basedpyright /tmp/test.py
import sys

if sys.platform == "win32":
    a = "a" + 1

print(3)
noprint(3)

EOF
```
Output:
```
basedpyright 1.15.1
based on pyright 1.1.374
/tmp/test.py
  /tmp/test.py:4:5 - error: Type of "a" is unknown (reportUnknownVariableType)
  /tmp/test.py:4:9 - error: Operator "+" not supported for types "Literal['a']" and "Literal[1]" (reportOperatorIssue)
  /tmp/test.py:7:1 - error: "noprint" is not defined (reportUndefinedVariable)
3 errors, 0 warnings, 0 notes
```
Thanks @GaetanLepage!

Reviewed-by: kiike <kiike@users.noreply.github.com>
