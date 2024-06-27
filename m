From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.12.6 -> 1.13.1
Date: Thu, 27 Jun 2024 22:06:24 +0000
Message-ID: <323025.c2195746063@nixpkgs.nixlore.dev>
In-Reply-To: <323025@nixpkgs.nixlore.dev>
References: <323025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323025#issuecomment-2195746063
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix shell .#basedpyright -L`
```
 cat << EOF > test.py; basedpyright --version; basedpyright test.py
import sys

if sys.platform == "win32":
    a = "a" + 1
EOF
basedpyright 1.13.1
based on pyright 1.1.369
/home/kiike/projects/nixpkgs/test.py
  /home/kiike/projects/nixpkgs/test.py:1:8 - error: Import "sys" could not be resolved (reportMissingImports)
  /home/kiike/projects/nixpkgs/test.py:3:4 - error: Type of "platform" is unknown (reportUnknownMemberType)
  /home/kiike/projects/nixpkgs/test.py:4:5 - error: Type of "a" is unknown (reportUnknownVariableType)
3 errors, 0 warnings, 0 notes
```
