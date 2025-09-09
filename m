From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Tue, 09 Sep 2025 11:06:18 +0000
Message-ID: <395160.c3270187561@nixpkgs.nixlore.dev>
In-Reply-To: <395160@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#issuecomment-3270187561
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing out the new function, trying to use it as I had imagined using `lib.collect'`, I found out they did actually work a bit differently. With `lib.mapAttrsToListRecursiveCond` does not seem possible to avoid catching the leaf attrs of the sets where the recursion did not stop early.

Like, imagine you wanted to do the following:

```nix
# input:
{
  a.b.c.i-want-this-one = { x = 1; y = 2; };
  x.y.z.i-want-this-one-too = { x = 1; y = 2; };
  m.n.o.i-dont-want-this-one = { a = 3; b = 4; };
}

# output:
[
  { path = [ "a" "b" "c" "i-want-this-one" ]; value = { x = 1; y = 2; }; }
  { path = [ "x" "y" "z" "i-want-this-one-too" ]; value = { x = 1; y = 2; }; }
]
```

You might try something like the following:

```nix
lib.mapAttrsToListRecursiveCond
  (path: _value: !(lib.elem (lib.last path) [ "i-want-this-one" "i-want-this-one-too" ]))
  (path: value: { inherit path value; })
  input

# output: 
[
  { path = [ "a" "b" "c" "i-want-this-one" ]; value = { x = 1; y = 2; }; }
  { path = [ "x" "y" "z" "i-want-this-one-too" ]; value = { x = 1; y = 2; }; }
  { path = [ "m" "n" "o" "i-dont-want-this-one" "a" ]; value = 3; }
  { path = [ "m" "n" "o" "i-dont-want-this-one" "b" ]; value = 4; }
]
```

It's not possible to rewrite the condition to exclude the extra leaf nodes, because the current implementation with unconditionally include everything that is not an attrset in the result.

I'm wondering if it would be better to change `f : AttrSet -> Bool` to `f : a -> Bool`, and then testing the leaf nodes for inclusion. Then you should be able to add `!(isAttrs value) ||` to the condition to achieve the same result as what is done currently. Since it's merged so recently, maybe we could redo the implementation quickly before anyone starts using it? Although, I wonder if the `map` naming would be accurate anymore?
