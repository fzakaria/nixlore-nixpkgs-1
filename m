From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openai-triton-llvm: fix aarch64 and cross-compilation
Date: Fri, 17 Nov 2023 01:31:10 +0000
Message-ID: <267209.c1815595235@nixpkgs.nixlore.dev>
In-Reply-To: <267209@nixpkgs.nixlore.dev>
References: <267209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267209#issuecomment-1815595235
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/332d8dc702c82b25f03523c7f62505befb3ea6d5/pkgs/development/python-modules/torch/default.nix#L292-L293
We can likely fix the ``aarch64-darwin`` error by adding the following under this:
```nix
"-Wno-error=maybe-uninitialized"
"-Wno-error=stringop-overflow"
```

I don't really want to over-complicate this PR with these kinds of fixes though and I have no way of actually testing darwin without annoying people with ofborg access until it works.
On the bright side, the ``x86_64-darwin`` build just seems to be a timeout and not an error.
