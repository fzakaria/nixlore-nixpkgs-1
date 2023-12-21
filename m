From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2023/12/02 major updates (python312Packages, pythonRuntimeDepsCheckHook)
Date: Thu, 21 Dec 2023 10:30:34 +0000
Message-ID: <271586.c1866017322@nixpkgs.nixlore.dev>
In-Reply-To: <271586@nixpkgs.nixlore.dev>
References: <271586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271586#issuecomment-1866017322
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2884f6262ba5638254c6751bb8aa90cdacf34a78 added a few duplicate entries, caused evaluation failures like:

```
       error: duplicate formal function argument 'setuptools'

       at /mnt/archive/big/git/nixpkgs-staging-next/pkgs/development/python-modules/aioconsole/default.nix:8:3:

            7| , pythonOlder
            8| , setuptools
             |   ^
            9| }:
```

Proposed fix as:
- [x] `python3Packages.aioconsole` https://github.com/NixOS/nixpkgs/pull/275797:
