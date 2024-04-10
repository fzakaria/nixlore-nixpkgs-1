From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lib: add option parameter for default value priority
Date: Wed, 10 Apr 2024 00:13:07 +0000
Message-ID: <296979.rc1558505138@nixpkgs.nixlore.dev>
In-Reply-To: <296979.rc1538261400@nixpkgs.nixlore.dev>
References: <296979@nixpkgs.nixlore.dev> <296979.rc1538261400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296979#discussion_r1558505138
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -780,9 +780,11 @@ let
> [...]
>      let
>        # Add in the default value for this option, if any.
> -      defs' =
> -          (optional (opt ? default)
> -            { file = head opt.declarations; value = mkOptionDefault opt.default; }) ++ defs;
> +      defs' = (optional (opt ? default) {
> +        file = head opt.declarations;
> +        value = (if opt.additive or false then id else mkOptionDefault) opt.default;

I don't think the `additive` property works out, because it means that users will have to use `lib.mkForce` to change the defaults. What we really need is an option to push down `lib.mkOptionDefault` to the attribute leaves, e.g.

```nix
lib.mkOption {
  default = {
    foo = 0;
    bar.baz = 10;
    baz.qux = 20;
  };
  recursiveDefault = true;
}
```

turns into effectively

```nix
config = {
  foo = lib.mkOptionDefault 0;
  bar.baz = lib.mkOptionDefault 10;
  baz.qux = lib.mkOptionDefault 20;
}
```

This both overriding defaults without `lib.mkForce` and without clearing the rest.

And the `defaultPriority` idea either suffers from the same `lib.mkForce` problem if the priority is 100 (the default `config` priority) and the clearing problem for lower values (and the problem of default `config` values being ignored entirely for higher values).

---

Whatever solution we end up with though, we need to consider a way for options to stay backwards compatible. Because if they just add `recursiveDefault = true`, it can change behaviour.
