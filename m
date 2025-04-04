From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Fri, 04 Apr 2025 15:15:58 +0000
Message-ID: <395160.c2779029653@nixpkgs.nixlore.dev>
In-Reply-To: <395160@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#issuecomment-2779029653
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I re‐implemented the function using `concatMap` instead of `concatLists` + `mapAttrsToList`, which should be more efficient according to the Nix reference manual.

To avoid repeating `path ++ [ name ]` and `set.${name}` I introduced a second function `mapRecursive` into the recursion, I am however not sure if that is considered good style. `let` bindings for the new path and value would be an alternative if call stack depth is of concern.
