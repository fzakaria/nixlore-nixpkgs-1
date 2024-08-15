From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/using/overrides: manage package option expectations
Date: Thu, 15 Aug 2024 13:40:47 +0000
Message-ID: <331951.rc1718420400@nixpkgs.nixlore.dev>
In-Reply-To: <331951.rc1702816508@nixpkgs.nixlore.dev>
References: <331951@nixpkgs.nixlore.dev> <331951.rc1702816508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331951#discussion_r1718420400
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

Okay, how about this then:

```suggestion
Many packages, like the `foo` example above, provide package options with default values in their arguments, to facilitate overriding.
Because it's not usually feasible to test that packages build with all combinations of options, you might find that a package doesn't build if you override options to non-default values.

Package maintainers are not expected to fix arbitrary combinations of options.
If you find that something doesn't work, please submit a fix, ideally with a regression test.
If you want to ensure that things keep working, consider [becoming a maintainer](https://github.com/NixOS/nixpkgs/tree/master/maintainers) for the package.
```
