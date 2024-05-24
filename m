From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules: make `apply` mergeable
Date: Fri, 24 May 2024 10:43:08 +0000
Message-ID: <301472.c2129220028@nixpkgs.nixlore.dev>
In-Reply-To: <301472@nixpkgs.nixlore.dev>
References: <301472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301472#issuecomment-2129220028
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@physics-enthusiast

> How about having a 2-level merging system? First merge all the non-`apply` options. Then we treat apply itself like an option (with `mkDefault`s, `mkOverride`s, and `mkForce`s), and only apply one.

Laziness makes it so that the way things are evaluated is very flexible by default. We probably don't need to create "phases" like that at the module level, unless you really want to generate more actual options, in which case the overhead might double, or worst case something like exponential in the depth of submodule nestings. (In case both phases need to evaluate both phases of a submodule)

Instead of building something extra into the module system, we can already do this in the cases where we need it:
```nix
{ config, ... }:
{
  options = {
    foo = mkOption {
      type = <...>;
      apply = config.fooModifiers;
    };
    fooModifiers = mkOption {
      type = types.composedFunction;  # Example, this type doesn't exist yet
    };
  };
}
```
This way you can pick how you want the functions to be merged, and we don't need to complicate the module system or make it slower by even one conditional.
It also does not require that your users learn a new module system feature. Instead they'll find these options in the module documentation where it's relevant.
