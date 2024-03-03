From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Sun, 03 Mar 2024 14:50:02 +0000
Message-ID: <292993.c1975186928@nixpkgs.nixlore.dev>
In-Reply-To: <292993@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#issuecomment-1975186928
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, try running `nix-instantiate -A postgresql --argstr system x86_64-darwin`? Or whatever attribute is affected. Then you may be able to debug the problem locally.
> 
> You don't need such hardware for the evaluation itself, that only gets relevant when it comes to building stuff, but the ofborg error looks like it didn't even get to that.

Ah right, thanks for the hint. Both `postgresql` and `postgresql.tests` evaluate fine for `x86_64-darwin` for me locally. Thus, I assume this error is random noise and not related to this PR:

```
error: cannot connect to socket at '/nix/var/nix/gc-socket/socket': No such file or directory
```
