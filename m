From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.functionTo: preserve functionArgs
Date: Sun, 06 Jul 2025 12:37:42 +0000
Message-ID: <386208.c3041425169@nixpkgs.nixlore.dev>
In-Reply-To: <386208@nixpkgs.nixlore.dev>
References: <386208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386208#issuecomment-3041425169
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs calls all callables functions. `lib.isFunction` will behave as you expect, though its implementation is different. It won't reject a malformed `__functor`, and that's probably a good thing ("let it fail").
In general, it is preferable to use `lib` functions over `builtins` functions, as some of them have subtle or significant improvements like this. `lib` can do that, whereas `builtins` must remain backwards compatible.
