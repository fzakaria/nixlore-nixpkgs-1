From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: let `getAttrs` ignore nonexistent keys
Date: Mon, 30 Sep 2024 16:44:56 +0000
Message-ID: <345535.c2383692061@nixpkgs.nixlore.dev>
In-Reply-To: <345535@nixpkgs.nixlore.dev>
References: <345535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345535#issuecomment-2383692061
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recognize the problem, but I'm not happy about the solution.

- This blurs the intent of calling `getAttrs`

- This change delays errors to the moment where the result is accessed instead of the `getAttrs` call.
  In general, reporting errors sooner makes them easier to understand because it is closer to the caller's context. Some error context will literally be lost if the code can be abstracted to `reduce (produce x)` when `produce x` returns successfully and the trace of the `produce` part would have shown the info. The error trace of `produce x` is particularly relevant if it contains `addErrorContext` calls.

- > `removeAttrs`, which I've considered to be its opposite.

  This might be unnecessary, but let's formalize it a little bit.
  
  `removeAttrs a b` can be seen as difference $$A \setminus B$$ by forgetting the attribute values.
  Taking the complement of the second operand, we get $$A \setminus B^{\complement}$$, which is equivalent to the intersection of $$A$$ and $$B$$, i.e., $$A \cap B$$.

  To summarize, `removeAttrs` can be seen as a form of set difference, and then the complement operation transforms it into an intersection.

  So from that I conclude that we should just call it `lib.intersectAttrs`. This already exists in `builtins`, but doesn't accept the exact same types you'd like to use.
  
  I've proposed to change that in Nix, but it could certainly be done in `lib` instead, as far as I'm concerned, and that might be a better first step, or even a better approach altogether.
  
  The builtin is right, biased, ignoring the left-hand values, so that's also the operand that where we can allow a list of names instead of an attrset.
  
  See also   https://github.com/NixOS/nix/issues/9050


------



> As far as I can tell, the old implementation was `O(n)` where `n` is the size of the key list,

Probably needs to sort the keys internally anyway. A log factor is a lot like a constant factor though, so if we really want to say something about performance, we'll have to measure it.
