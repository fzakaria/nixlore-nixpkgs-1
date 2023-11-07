From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.fromSource`: init
Date: Tue, 07 Nov 2023 00:07:38 +0000
Message-ID: <261732.c1797060995@nixpkgs.nixlore.dev>
In-Reply-To: <261732@nixpkgs.nixlore.dev>
References: <261732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261732#issuecomment-1797060995
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible to do this already with

```nix
difference ./.
  (unions
    (lib.optional (builtins.pathExists ./generated.o) ./generated.o)
  )
```

But I think a convenient shorthand for this would be appropriate, I also had that in https://github.com/NixOS/nixpkgs/pull/222981, so I just created https://github.com/NixOS/nixpkgs/pull/265964 which adds a `lib.fileset.optional`!
