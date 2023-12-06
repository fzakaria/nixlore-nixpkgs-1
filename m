From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wakelan
Date: Wed, 06 Dec 2023 12:28:20 +0000
Message-ID: <272454.c1842769444@nixpkgs.nixlore.dev>
In-Reply-To: <272454@nixpkgs.nixlore.dev>
References: <272454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272454#issuecomment-1842769444
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does
```console
 nix run github:NixOS/nixpkgs/4939229242b084d6c0950769aa4dc0de7244fe21#wakelan -- -h
```
work for you?

or
```console
nix build --impure --expr 'with import <nixpkgs> {}; wakelan.overrideAttrs { env.CFLAGS = "-std=c89"; }'  && ./result/bin/wakelan -h
```
