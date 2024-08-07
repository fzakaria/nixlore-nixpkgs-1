From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.mapDataRecursiveCond: init
Date: Wed, 07 Aug 2024 02:57:54 +0000
Message-ID: <331384.c2272521787@nixpkgs.nixlore.dev>
In-Reply-To: <331384@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384#issuecomment-2272521787
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As another main `lib` maintainer, I fully agree with @roberth that we should be conservative with changes to such core functions. In particular I'm also arguing for [an explicitly specified stability guarantee](https://github.com/NixOS/nixpkgs/pull/322733).

Changing `mapAttrsRecursiveCond` like this actually has the chance to change evaluation results and cause breakages. As an example

```nix
lib.mapAttrsRecursive (as: value:
  if lib.isList value then
    value ++ [ 3 ]
  else
    value + 3
) { a = [ 10 ]; b = 20; }
```

Before this PR, this expression evaluates to:
```nix
{ a = [ 10 3 ]; b = 23; }
```

After:
```nix
{ a = [ 13 ]; b = 23; }
```

So I definitely don't think this would be okay.
