From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calc: malformed documentation file
Date: Mon, 13 Jan 2025 18:15:31 +0000
Message-ID: <373512.c2587868517@nixpkgs.nixlore.dev>
In-Reply-To: <373512@nixpkgs.nixlore.dev>
References: <373512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373512#issuecomment-2587868517
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsurprisingly, it looks like adding `less` to `nativeBuildInputs` fixes it:
```console
$ cat $(nix build --impure --expr 'let pkgs = import (builtins.getFlake "nixpkgs-unstable") {}; in pkgs.calc.overrideAttrs (oldAttrs: { nativeBuildInputs = oldAttrs.nativeBuildInputs or [] ++ [ pkgs.less ]; })' --no-link --print-out-paths)/share/calc/help/usage | head
.\"
.\" Copyright (C) 1999-2007,2014,2018,2021	Landon Curt Noll
.\"
.\" Calc is open software; you can redistribute it and/or modify it under
.\" the terms of the version 2.1 of the GNU Lesser General Public License
.\" as published by the Free Software Foundation.
.\"
.\" Calc is distributed in the hope that it will be useful, but WITHOUT
.\" ANY WARRANTY; without even the implied warranty of MERCHANTABILITY
.\" or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU Lesser General
```
