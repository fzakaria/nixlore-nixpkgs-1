From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.13.1 -> 1.13.2
Date: Thu, 04 Jul 2024 08:53:20 +0000
Message-ID: <324504.r2158365578@nixpkgs.nixlore.dev>
In-Reply-To: <324504@nixpkgs.nixlore.dev>
References: <324504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324504#pullrequestreview-2158365578
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Working perfectly
```
nix build .#basedpyright -L --print-out-paths
[...]
/nix/store/zv7g5np1kc1xw0sryj3x7wk19jllgp8b-basedpyright-1.13.2
 cat << EOF > test.py; ./result/bin/basedpyright --version; ./result/bin/basedpyright test.py
import sys

if sys.platform == "win32":
    a = "a" + 1
EOF
basedpyright 1.13.2
based on pyright 1.1.370
/home/kiike/projects/nixpkgs/test.py
  /home/kiike/projects/nixpkgs/test.py:1:8 - error: Import "sys" could not be resolved (reportMissingImports)
  /home/kiike/projects/nixpkgs/test.py:3:4 - error: Type of "platform" is unknown (reportUnknownMemberType)
  /home/kiike/projects/nixpkgs/test.py:4:5 - error: Type of "a" is unknown (reportUnknownVariableType)
3 errors, 0 warnings, 0 notes
```
Thanks for updating it so quickly @GaetanLepage!

Reviewed-by: kiike <kiike@users.noreply.github.com>
