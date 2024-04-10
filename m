From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lib: add option parameter for default value priority
Date: Wed, 10 Apr 2024 03:29:11 +0000
Message-ID: <296979.rc1558787823@nixpkgs.nixlore.dev>
In-Reply-To: <296979.rc1538261400@nixpkgs.nixlore.dev>
References: <296979@nixpkgs.nixlore.dev> <296979.rc1538261400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296979#discussion_r1558787823
X-GitHub-Login: Atemu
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

> I don't think the `additive` property works out, because it means that users will have to use `lib.mkForce` to change the defaults.

Well yes, that is the intention ;)

This flag is the alternative for the pattern of setting the additive default in the implementation. You'd also need mkForce in that case.

This flag should only be used where the user could conceivably want the defaults to remain in place in all but extreme edge-cases.

> What we really need is an option to push down `lib.mkOptionDefault` to the attribute leaves

I think for that purpose it'd be preferable to do this:

```Nix
foo = mkOption {
  additive = true; # Or defaultPriority = ...
  default = {
    foo = lib.mkOptionDefault 0;
    bar.baz = lib.mkOptionDefault 10;
    baz.qux = lib.mkOptionDefault 20;
  };
};
```

This strikes me as a lot simpler than a new boolean flag because with the default being "normal" priority (what's the term here actually?), you have full control of the attrs' priorities and can simply do all your fine-grained priority declarations there. Before, any priorities here would have been clamped to the option default priority unconditionally.
