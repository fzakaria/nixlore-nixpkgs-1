From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Sun, 28 Jul 2024 13:41:41 +0000
Message-ID: <330589.c2254523553@nixpkgs.nixlore.dev>
In-Reply-To: <330589@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#issuecomment-2254523553
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed yes because if declaring a formal arg without actually using it (i.e. by referencing in `@arg`) may results in a common mistake:
> 
> ```
> nix-repl> ({ a ? "foo" }@attrs: attrs.a) { }
> error: attribute 'a' missing
> 
>        at «string»:1:23:
> 
>             1| ({ a ? "foo" }@attrs: attrs.a) { }
>              |                       ^
> 
> nix-repl> 
> ```
> 
> In this case, while the lambda is called, `a` -> `"foo"`, however `attrs` -> `{ }`, and thus `attrs.a` is undefined.
> 

I know this example a few days ago.

However, this example is not relevant here.  There is not any `args.a` or `attrs.a` in this PR.  It is `finalAttrs.a`.

> So in our "builder" example, I suggest always explicitly USE the declaration like:
> 
> `{ foo, bar, ... }@args: someOtherFunction (args // { inherit foo bar; })`
