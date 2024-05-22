From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] root: 6.30.06 -> 6.32.00
Date: Wed, 22 May 2024 12:44:24 +0000
Message-ID: <310309.c2124701706@nixpkgs.nixlore.dev>
In-Reply-To: <310309@nixpkgs.nixlore.dev>
References: <310309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310309#issuecomment-2124701706
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the comment! I don't where these failures come from, but thanks for the hint with `nixpkgs-review`!

The message was automated, as I remotely ran a build on my workstation (at a meeting this week)
Apparently, the issue is an incorrect hash in your drv:
```
error: hash mismatch in fixed-output derivation '/nix/store/byyp19sz858999663gipmrgbdhqjmlj1-root.drv':
         specified: sha256-tfzTQSwa6FdA31KTmXz9BJJZIJlEer564DILN66wBN8=
            got:    sha256-LOzMT6u2E53zUWe1L+v1ovrjjV32/4VEnYjz7lQ+U8o=
```

PS: When updating the PR from 6.32.00-rc1 to the actual release, you [didn't update the corresponding hash](https://github.com/NixOS/nixpkgs/compare/d042f5ebc0af08ca271d0702e153ded06523c32d..753beeccdcc7b82b0b97fd5e3c549f6331c8275f#diff-1c8a285a710c3b6a6158dd93bbcb25e7f05f8eec07e8d742393502e6081f2d88).
