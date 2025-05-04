From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.cli.toGNUCommandLine: incorrect/inconsistent behavior
Date: Sun, 04 May 2025 13:49:07 +0000
Message-ID: <404121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404121
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following expression:
```nix
lib.cli.toGNUCommandLine {} {test = true;}
```
produces the following, as expected:
```nix
[ "--test" ]
```
but:
```nix
lib.cli.toGNUCommandLine {} {test = [true true];}
```
produces unexpected and error-prone `"true"` arguments:
```nix
[
  "--test"
  "true"
  "--test"
  "true"
]
```
This makes it impossible to specify common arguments like `--verbose` multiple times. The result should instead be:
```nix
[
  "--test"
  "--test"
]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404121
