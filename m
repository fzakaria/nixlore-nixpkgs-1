From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.14.0 -> 1.15.0
Date: Wed, 24 Jul 2024 20:46:26 +0000
Message-ID: <329639.c2248869574@nixpkgs.nixlore.dev>
In-Reply-To: <329639@nixpkgs.nixlore.dev>
References: <329639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329639#issuecomment-2248869574
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
cat << EOF > test.py; basedpyright --version; basedpyright test.py
import sys
          
if sys.platform == "win32":
    a = "a" + 1
               
print(3)
noprint(3)
          
EOF
```
Output:
```
basedpyright 1.15.0
based on pyright 1.1.373
/home/kiike/projects/nixpkgs/test.py
  /home/kiike/projects/nixpkgs/test.py:4:5 - error: Type of "a" is unknown (reportUnknownVariableType)
  /home/kiike/projects/nixpkgs/test.py:4:9 - error: Operator "+" not supported for types "Literal['a']" and "Literal[1]" (reportOperatorIssue)
  /home/kiike/projects/nixpkgs/test.py:7:1 - error: "noprint" is not defined (reportUndefinedVariable)
3 errors, 0 warnings, 0 notes
```
