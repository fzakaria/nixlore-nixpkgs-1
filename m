From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.functionTo: preserve functionArgs
Date: Sat, 05 Jul 2025 15:28:38 +0000
Message-ID: <386208.c3039181207@nixpkgs.nixlore.dev>
In-Reply-To: <386208@nixpkgs.nixlore.dev>
References: <386208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386208#issuecomment-3039181207
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this broke my code which relies on `builtins.isFunction`, including my own code and libs I use (like [nix-filter](https://github.com/numtide/nix-filter/blob/f7653272fd234696ae94229839a99b73c9ab7de0/default.nix#L104))

I don't see any builtin or helper in lib which could be used to check if value is function or a functor. IMHO there should be an `isCallable` builtin (given that __functor is a language level thing), but in the meantime I propose adding the following to lib:

```nix
isCallable = f: builtins.isFunction (f.__functor or f); 
```
