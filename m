From: "ModProg" <ModProg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a function `lib.not` or `lib.trivial.not`
Date: Sat, 15 Feb 2025 11:21:17 +0000
Message-ID: <382289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382289
X-GitHub-Login: ModProg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if there has been a feature request for this already, but it's really difficult to search for "not"...

What I'm proposing is a function like this:
```nix
not = a: if builtins.isFunction a then (b: not (a b)) else !a;
```

It allows "wrapping" any boolean returning function to e.g. simply get things like

```nix
notNull = not builtins.isNull;
notAll = not builtins.all;
```

but can also be used to e.g. `not` with piping

```nix
null |> bultins.isNull |> not
```

as well as quite useful to avoid defining lambdas for things like

```nix
builtins.all (not builtins.isNull) [1 2 3 null]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/382289
