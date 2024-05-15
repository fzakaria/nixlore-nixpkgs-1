From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: init at 1.12.3
Date: Wed, 15 May 2024 14:35:26 +0000
Message-ID: <308503.c2112718836@nixpkgs.nixlore.dev>
In-Reply-To: <308503@nixpkgs.nixlore.dev>
References: <308503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308503#issuecomment-2112718836
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to latest version released today.
```
 nix shell .#basedpyright -L
[...]

 cat << EOF > test.py; basedpyright --version; basedpyright test.py
import sys

if sys.platform == "win32":
    a = "a" + 1
EOF
basedpyright 1.12.2
based on pyright 1.1.363
/home/kiike/projects/nixpkgs/test.py
  /home/kiike/projects/nixpkgs/test.py:4:5 - error: Type of "a" is unknown (reportUnknownVariableType)
  /home/kiike/projects/nixpkgs/test.py:4:9 - error: Operator "+" not supported for types "Literal['a']" and "Literal[1]" (reportOperatorIssue)
2 errors, 0 warnings, 0 notes
```
