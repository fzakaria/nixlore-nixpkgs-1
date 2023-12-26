From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: Use bespoke type checking
Date: Tue, 26 Dec 2023 02:22:56 +0000
Message-ID: <273935.c1869202395@nixpkgs.nixlore.dev>
In-Reply-To: <273935@nixpkgs.nixlore.dev>
References: <273935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273935#issuecomment-1869202395
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One small question though: union takes a list of types, yet like either it is mostly instantiated with exactly two types. What would be the performance impact of adding a special case there too? (IIRC the big module system has either for two types and oneOf for more. I could live with union and union2 or union and either, or even just union where the special casing happens internally and transparently.)

I haven't measured it, but I think it should have ~0 performance impact:
The list of the union is allocated when the type is created and then re-used.
The only difference then would be whether the "compiled" type would execute as 
``` nix
t1: t2: v: t1.verify v || t2.verify v
```
or
``` nix
t1: t2: let
  union' = [ t1 t2 ];
in v: any (t: t.verify v) union'
```
