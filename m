From: "ModProg" <ModProg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a function `lib.not` or `lib.trivial.not`
Date: Sat, 15 Feb 2025 21:29:21 +0000
Message-ID: <382289.c2661112889@nixpkgs.nixlore.dev>
In-Reply-To: <382289@nixpkgs.nixlore.dev>
References: <382289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382289#issuecomment-2661112889
X-GitHub-Login: ModProg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think accepting a function is a bit too surprising, but a name for `a: !a` is helpful for use in higher order functions like `map` or `all`.

Well we could have a separate name for it like `notFunction` or `inverseFunction`.

> 
> > `notAll = not builtins.all;`
> 
> This doesn't work.

I did try it locally and it worked in nix repl.

> Isn't this more straightforward?
> 
> ```diff
> -builtins.all (not builtins.isNull) [1 2 3 null]
> +builtins.all (x: x != null) [1 2 3 null]
> ```

Personally I like to use function references over closures, but that is obviously a matter of taste. And `isNull` was just the first function I thought of, could also be `isFunction`.
