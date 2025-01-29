From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Discourage use of extend
Date: Wed, 29 Jan 2025 21:12:17 +0000
Message-ID: <376033.c2622863118@nixpkgs.nixlore.dev>
In-Reply-To: <376033@nixpkgs.nixlore.dev>
References: <376033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376033#issuecomment-2622863118
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how to display the doc-comment in the repl

Seems to work in the repl, Nix 2.25

```
nix-repl> :doc lib.extend
Function extend
    … defined at /home/user/h/nixpkgs/lib/default.nix:38:20

    Patch the Nixpkgs library
[...]
```

I guess for nixdoc we'd have to construct a fake sublibrary to represent the top level or something to make it work? We can't just do `lib` because that has a copy of a majority of functions.
