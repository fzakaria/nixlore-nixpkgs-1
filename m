From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/attrsets: remove copies of recurseIntoAttrs, add recurseIntoAttrsIf
Date: Mon, 30 Dec 2024 19:56:16 +0000
Message-ID: <367489.c2565864612@nixpkgs.nixlore.dev>
In-Reply-To: <367489@nixpkgs.nixlore.dev>
References: <367489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367489#issuecomment-2565864612
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would expect this to behave as

```nix
rec {
/** Apply a function if the condition holds; return argument unmodified otherwise. */
applyIf = cond: f: if cond then f else (x: x);
recurseIntoAttrsIf = cond: applyIf cond recurseIntoAttrs;
}
```

With `applyIf`, we don't need any of the other `*If` helpers.
I don't think we have this yet?
I've used the name `when` for it in some Nix, Elm or Haskell code, but something more explicit is probably better.
