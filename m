From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ray: fix `optional-dependencies.all` eval
Date: Sat, 19 Apr 2025 14:57:38 +0000
Message-ID: <399997.c2816739697@nixpkgs.nixlore.dev>
In-Reply-To: <399997@nixpkgs.nixlore.dev>
References: <399997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399997#issuecomment-2816739697
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make `lib.fix` terminate it requires that self-recursive value would be lazy and throw-away on it's recursive value. For example this fails:

```
nix-repl> :p lib.fix (self: { a = [ 1 ]; b = [ 2 ];  all = lib.flatten (builtins.attrValues self);})
{
  a = [ 1 ];
  all = «error: infinite recursion encountered»;
  b = [ 2 ];
}
```

While this works:

```
nix-repl> :p lib.fix (self: { a = [ 1 ]; b = [ 2 ]; all = lib.flatten (builtins.attrValues (builtins.removeAttrs self ["all"]));})  
{
  a = [ 1 ];
  all = [
    1
    2
  ];
  b = [ 2 ];
}
```

You need to filter `all` out explicitly (or not introduce it in the first place) to avoid recursion.

What form should I use?
