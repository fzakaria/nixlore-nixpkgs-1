From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Sat, 31 May 2025 21:05:34 +0000
Message-ID: <412746.rc2118250568@nixpkgs.nixlore.dev>
In-Reply-To: <412746.patch.dce0fe45585a@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.patch.dce0fe45585a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2118250568
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1167,6 +1167,40 @@ let
> [...]
> +          only when modules *don't* set the `config` or `options`
> +          keys, all keys are interpreted as option definitions in the
> +          `config` section. Enabling this option implicitly puts all
> +          attributes in the `config` section.
> +
> +          With this option enabled, defining a non-`config` section
> +          requires using a function:
> +          `the-submodule = { ... }: { options = { ... }; }`.

Let's not arbitrarily duplicate documentation. It will go out of sync.

I'd like the docs to be _moved_ here with `nixdoc` to put it back in the manual instead.
Until then:

```suggestion
        See https://nixos.org/manual/nixos/unstable/#sec-option-types-submodule
```
