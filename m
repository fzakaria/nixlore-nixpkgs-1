From: "alejandro-colomar" <alejandro-colomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: 6.05.01 -> 6.7
Date: Mon, 15 Apr 2024 23:11:48 +0000
Message-ID: <300797.c2057962709@nixpkgs.nixlore.dev>
In-Reply-To: <300797@nixpkgs.nixlore.dev>
References: <300797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300797#issuecomment-2057962709
X-GitHub-Login: alejandro-colomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another inconvenience we had to do is to use ` "SHELL=env"`. By default `nixpkgs` passes `SHELL=/path/to/bash` which clobbered default value of:
> 
> ```
> GNUmakefile:SHELL       := /usr/bin/env
> GNUmakefile:.SHELLFLAGS := -S '$(BASH) -Eeuo pipefail -c'
> ```
> 
> and the resulting errors was a big head scratch when `bash` started complaining about `-S` option.
> 
> `nixpkgs` does not provide `/usr/bin/env` binary in the build sandbox,

Hmmm.  I can fix that one.  Since make(1) doesn't need a path, and it works with just the program name, I can use `env` instead of `/usr/bin/env`.  Out of curiosity, where do you have env(1)?

Also, since I don't need to specify the program path, calling `bash` directly might be just as good, and we can avoid the weirdness of using env(1).

How about this?

```makefile
SHELL := bash
.SHELLFLAGS := -Eeuo pipefail -c
```
