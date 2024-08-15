From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/using/overrides: manage package option expectations
Date: Thu, 15 Aug 2024 15:56:00 +0000
Message-ID: <331951.rc1718609504@nixpkgs.nixlore.dev>
In-Reply-To: <331951.rc1702816508@nixpkgs.nixlore.dev>
References: <331951@nixpkgs.nixlore.dev> <331951.rc1702816508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331951#discussion_r1718609504
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overrides.chapter.md b/doc/using/overrides.chapter.md
> @@ -40,6 +40,8 @@ import pkgs.path { overlays = [ (self: super: {
>  
>  In the first example, `pkgs.foo` is the result of a function call with some default arguments, usually a derivation. Using `pkgs.foo.override` will call the same function with the given new arguments.
>  
> +Many packages, like the `foo` example above, provide package options with default values in their arguments, to facilitate overriding. Because it's not usually feasible to test that packages build with all combinations of options, you might find that a package doesn't build if you override options to non-default values. Package maintainers are not expected to fix arbitrary combinations of options, so if you want to use non-default package options and find that it doesn't work, don't be surprised if you're asked to fix it yourself.

Ooh, thanks for the an alternative proposal. :)  I was worried this wasn't going to go anywhere.

In https://github.com/NixOS/nixpkgs/pull/331999 I agreed to maintain specifically `pipewire.override { enableSystemd = false; }`, but not pipewire overall.  So we could mention that possibility, but on the other hand I think this might be the only occurrence of it, so maybe it's better not to suggest it unless it becomes a more widespread practice.

Does your suggested change address your concern that you said rubbed you the wrong way before?  I think maybe I misunderstood it at the time — at the time I thought you didn't want the manual to warn about imperfect package maintenance, but now re-reading it I think maybe you meant not wanting the manual to say that people should expect an unpleasant reaction from maintainers?

(To be clear, I never wanted to express that people should express a hostile, "snarky", etc. reaction from maintainers, just that they should be aware it's reasonable for the maintainer not to want to fix all the option combinations.)
