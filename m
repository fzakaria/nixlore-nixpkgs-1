From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inkscape: 1.3.2 -> 1.4
Date: Fri, 25 Oct 2024 08:41:54 +0000
Message-ID: <348253.c2437226855@nixpkgs.nixlore.dev>
In-Reply-To: <348253@nixpkgs.nixlore.dev>
References: <348253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348253#issuecomment-2437226855
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ModuleNotFoundError: No module named 'zstandard'

Python dependencies are not specified correctly looking at it.

This list seems more real: https://gitlab.com/inkscape/inkscape/-/blob/master/buildtools/msys2installdeps.sh#L84
Or the one in the Arch Linux package: https://gitlab.archlinux.org/archlinux/packaging/packages/inkscape/-/blob/main/.SRCINFO

Some dependencies are also specified multiple times: 
See `++ inkex.propagatedBuildInputs` 

```
nix-repl> map lib.getName  pkgs.python3Packages.inkex.propagatedBuildInputs
[
  "cssselect"
  "lxml"
  "numpy"
  "pygobject"
  "pyserial"
  "python3"
]
```
