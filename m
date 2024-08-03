From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/using/overrides: manage package option expectations
Date: Sat, 03 Aug 2024 19:47:08 +0000
Message-ID: <331951.rc1702867331@nixpkgs.nixlore.dev>
In-Reply-To: <331951.rc1702816508@nixpkgs.nixlore.dev>
References: <331951@nixpkgs.nixlore.dev> <331951.rc1702816508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331951#discussion_r1702867331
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

> Okay so do you rather want to say "this stuff exists but doesn't really scale, so don't expect all the options to work and don't push to add more"?

Yes to not expecting them to work, but adding more is fine — the risk is that we end up with options that nobody cares about, and so nobody is putting any effort into keeping them working.

> describe the desired end state of the system and thus nudge people to behave such that we eventually arrive at that state.

For me, the desired end state of the system is that package maintainers are open to adding and keeping plenty of options, because they don't fear being held responsible for them working, or having to repeatedly deal with issues about them not working, which is emotionally taxing when you keep having to let people down because they didn't know what to expect.  Not doing anything to manage expectations reach making Nixpkgs less useful, because maintainers will proactively remove options to avoid being inundated with this sort of issue.
