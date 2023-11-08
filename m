From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.fileset.maybeMissing`: init
Date: Wed, 08 Nov 2023 21:08:08 +0000
Message-ID: <265964.c1802676935@nixpkgs.nixlore.dev>
In-Reply-To: <265964@nixpkgs.nixlore.dev>
References: <265964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265964#issuecomment-1802676935
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This particular use case I also encountered while working on the original WIP, and @alyssais being one of the first users and immediately running into it too gives me the feeling we should support this. The alternative without this function is too verbose:

```nix
unions (lib.optional (builtins.pathExists ./generated.o) ./generated.o))

# With this PR:
maybeMissing ./generated.o
```

Even just the fact that the path needs to be repeated will make anybody needing this want to write a function for it! I think `lib.fileset` should be a batteries-included library that just lets you do what you need to do, without having to create extra functions or write boilerplate.
