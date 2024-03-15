From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.foldl': avoid unnecessary function call
Date: Fri, 15 Mar 2024 22:58:19 +0000
Message-ID: <296272.c2000605500@nixpkgs.nixlore.dev>
In-Reply-To: <296272@nixpkgs.nixlore.dev>
References: <296272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296272#issuecomment-2000605500
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does change semantics slightly, but it might be fine, ping @roberth:

Before:
```
nix-repl> foldl' null (throw "hi")
«lambda @ /home/infinisil/src/nixpkgs/lib/lists.nix:138:5»
```

After:
```
nix-repl> foldl' null (throw "hi")
error: hi
```

Builtin, same behavior as before:
```
nix-repl> builtins.foldl' null (throw "hi")
«primop-app»
```
