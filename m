From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/using/overrides: manage package option expectations
Date: Sat, 03 Aug 2024 19:28:28 +0000
Message-ID: <331951.rc1702865196@nixpkgs.nixlore.dev>
In-Reply-To: <331951.rc1702816508@nixpkgs.nixlore.dev>
References: <331951@nixpkgs.nixlore.dev> <331951.rc1702816508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331951#discussion_r1702865196
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overrides.chapter.md b/doc/using/overrides.chapter.md
> @@ -40,6 +40,8 @@ import pkgs.path { overlays = [ (self: super: {
>  
>  In the first example, `pkgs.foo` is the result of a function call with some default arguments, usually a derivation. Using `pkgs.foo.override` will call the same function with the given new arguments.
>  
> +Many packages, like the `foo` example above, provide package options with default values in their arguments, to facilitate overriding. Because it's not usually feasible to test that packages build with all combinations of options, you might find that a package doesn't build if you override options to non-default values. Package maintainers are not expected to fix arbitrary combinations of options, so if you want to use non-default package options and find that it doesn't work, don't be surprised if you're asked to fix it yourself.

Okay so do you rather want to say "this stuff exists but doesn't really scale, so don't expect all the options to work and don't push to add more"?

And where to add what to expect from maintainers... generally I'd say "in the contributor guide", but still I doubt we want to convey "if you ask this you'll get snarky responses" and would instead suggest phrasing it as a recommendation for maintains on how to deal constructively with certain situations, or even better: describe the desired end state of the system and thus nudge people to behave such that we eventually arrive at that state.

On formatting: We don't have it written in the Nixpkgs docs guidelines, it's only in the Nix manual, but I prefer getting there incrementally short of introducing automatic formatting (which we should surely have eventually) over maintaining consistency with problematic practices.
