From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.genAttrs: make argument's order curry-friendly
Date: Fri, 21 Feb 2025 05:27:13 +0000
Message-ID: <383812.c2673499677@nixpkgs.nixlore.dev>
In-Reply-To: <383812@nixpkgs.nixlore.dev>
References: <383812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383812#issuecomment-2673499677
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's worth noting that in many cases, the current form is quite a bit nicer, since it allows the function body to follow in a way that is syntactically pleasing.
>
> ```
> lib.genAttrs foo (bar: {
>   foobar = "foo-${bar}";
> })
> ```

This is only because the list is defined elsewhere, and the function is defined inline. Here is a counterargument:

```nix
lib.genAttrs mapper [
  "a"
  "few"
  "names"
  "in"
  "the"
  "list"
]
```

If the mapping function is short enough, then you don't even have to introduce foreign values:

```nix
lib.genAttrs (nane: "my-" + name) [
  "a"
  "few"
  "names"
  "in"
  "the"
  "list"
]
```

It's very easy to do _this_, and then it becomes even smaller (the `genAttrs` call):

```nix
let
  mapper = bar: {
    foobar = "foo-${bar}";
    # ...
  };
  special-list = [
    "a"
    "few"
    "names"
    "in"
    "the"
    "list"
  ];
  attrs = lib.genAttrs mapper special-list;
in
```

> But that's not the most important thing. IMO this change only creates _more_ confusion. If this PR were merged and I hadn't seen it, I would be very confused seeing code using the newly allowed form.

Why are you confused? Anyone can be confused when a change comes out. Without a reason, I don't see here (in the quote) anything against the merge.

> Not to mention, this sort of loose typing is generally considered undesirable.

[Yes](https://matrix.to/#/!RRerllqmbATpmbJgCn:nixos.org/$wwhU0J1gtsPZRh_DwHAtywXr1w_GrIAPI6opFl_LfJQ). But only _generally_. Here the type of arguments are different and there are only 2 branches in total. I think it is nowhere near as bad as some loosely typed function signatures/implementations can be. See the link for some extra context.

> I do not think the convention of having the function as the first argument is as important as these other considerations.

I do not agree. This all started _because_ I was confused when I built a mental model of "first goes function from `builtins`/`lib`/`pkgs`, after the function that maps a to b, then goes the rest" after using a bunch of functions that have mapping function as the first argument, and all of a sudden here this argument goes last. Regarding "these other considerations", currently, I only see that the kind of "ducktyping" style arguments are not perfect generally, but again, the proposed implementation is dead simple, so in this exact situation it isn't bad. And the only reason this looseness is introduced is because no one wants to break anything. This way we have a compromise. Initially, I also didn't like it, but it has grown on me and in the end, the people that used it with function last will still be happy (they can continue using it like they always did), new people and API-wise will also be happy, because the API is more consistent, therefore simpler to remember, get the hang of it, see the pattern. And of course, it enables currying, which is a great feature of functional programming and Nix in particular (which is the other way to say "consistent API" in this case).

I will probably be right if I say that you have a factor of "got used to the old way" and I have a factor of "I saw it being done the one way in many cases, and suddenly this is done the opposite way _without any reasoning_". That last point actually still bugs me. After looking closely at it, it comes from 5e83e93e97625bdeac8cbeb965b4d60aa2bf2558 committed by @edolstra. If you can give us some insight on the initial order of arguments, that would be great. :) I do see that the fork was last updated 5 years ago (while still being active elsewhere).
