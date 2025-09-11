From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Thu, 11 Sep 2025 10:39:49 +0000
Message-ID: <395160.c3279847134@nixpkgs.nixlore.dev>
In-Reply-To: <395160@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#issuecomment-3279847134
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

De Morgan style:
`if isAttrs && pred then recurse else collect`
:= 
`if ! isAttrs ||  ! pred  then collect else recurse`

So we can spot that we always collect if the value is not an attribute set, independently from the predicate.
Which can be problematic in non-homogenous attribute sets.

we might accept this as *consistent* to `mapAttrsRecursiveCond` which uses the same logic, and implement a less opinionated logic in #342330, 
The problem is the static `isAttrs` which is needed for recursing, but also affect the opposite branch which is when to `collect`

According to the docs of [`mapAttrsRecursiveCond`](
https://noogle.dev/f/lib/attrsets/mapAttrsRecursiveCond) the following can be used to collect `derivations` but this would also collect any primitve value (or lists), due to this exact problem.

```nix-repl
nix-repl> lib.mapAttrsRecursiveCond (as: ! lib.isDerivation as) (p: lib.id) { hello = pkgs.hello; a = 1; }
{
  a = 1;
  hello = «derivation /nix/store/5g60vyp4cbgwl12pav5apyi571smp62s-hello-2.12.2.drv»;
}
```

(Sorry for splitting my thoughts, i hope you could follow :) )
