From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.foldl': avoid unnecessary function call
Date: Sat, 16 Mar 2024 10:02:09 +0000
Message-ID: <296272.c2001935053@nixpkgs.nixlore.dev>
In-Reply-To: <296272@nixpkgs.nixlore.dev>
References: <296272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296272#issuecomment-2001935053
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's almost an eta-reduction, if it wasn't for the `seq`.

> After:
> 
> ```
> nix-repl> foldl' null (throw "hi")
> error: hi
> ```

Workaround: eta expansion:

```nix
nix-repl> list: lib.foldl' null (throw "hi") list
«lambda @ «string»:1:1»
```

If you could document all the info in this thread, I'd be happy to merge this.
It provides a slight [Nixpkgs performance](https://github.com/NixOS/nixpkgs/pull/296272/checks?check_run_id=22727554945) benefit.
Note that cpu time and `gc-` stats can be noisy, but the other stats don't lie.
