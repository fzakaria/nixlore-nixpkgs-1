From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode, vscodium: `--help` errors out
Date: Thu, 29 Feb 2024 11:19:08 +0000
Message-ID: <292182.c1970919357@nixpkgs.nixlore.dev>
In-Reply-To: <292182@nixpkgs.nixlore.dev>
References: <292182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292182#issuecomment-1970919357
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't repro this on `master` either.
```
$ git rev-parse HEAD
728d2d1fd999b9be599793a12bae719709129577

$ nix run .#vscodium -- --help | head
VSCodium 1.86.2

Usage: codium [options][paths...]

To read from stdin, append '-' (e.g. 'ps aux | grep code | codium -')

Options
  -d --diff <file> <file>                    Compare two files with each
                                             other.
  -m --merge <path1> <path2> <base> <result> Perform a three-way merge by

$ env NIXPKGS_ALLOW_UNFREE=1 nix run .#vscode --impure -- --help | head
Visual Studio Code 1.86.2

Usage: code [options][paths...]

To read from stdin, append '-' (e.g. 'ps aux | grep code | code -')

Options
  -d --diff <file> <file>                    Compare two files with each
                                             other.
  -m --merge <path1> <path2> <base> <result> Perform a three-way merge by
```
