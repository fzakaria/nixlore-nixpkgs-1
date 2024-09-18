From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.17.4 -> 1.17.5
Date: Wed, 18 Sep 2024 13:48:37 +0000
Message-ID: <342806.c2358525918@nixpkgs.nixlore.dev>
In-Reply-To: <342806@nixpkgs.nixlore.dev>
References: <342806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342806#issuecomment-2358525918
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test on x86_64-linux:
```
cat << EOF > test.py; ./result/bin/basedpyright --version; ./result/bin/basedpyright test.py
import sys

if sys.platform == "win32":
    a = "a" + 1

print(3)
noprint(3)

EOF
basedpyright 1.17.5
based on pyright 1.1.381
/home/kiike/projects/nixpkgs/test.py
  /home/kiike/projects/nixpkgs/test.py:4:5 - error: Type of "a" is unknown (reportUnknownVariableType)
  /home/kiike/projects/nixpkgs/test.py:4:9 - error: Operator "+" not supported for types "Literal['a']" and "Literal[1]" (reportOperatorIssue)
  /home/kiike/projects/nixpkgs/test.py:7:1 - error: "noprint" is not defined (reportUndefinedVariable)
3 errors, 0 warnings, 0 notes
```
