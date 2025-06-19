From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex: 0.1.2504301751 -> 0.2.0 (rust version)
Date: Thu, 19 Jun 2025 19:26:45 +0000
Message-ID: <418238.rc2157556111@nixpkgs.nixlore.dev>
In-Reply-To: <418238.patch.587c9559d089@nixpkgs.nixlore.dev>
References: <418238@nixpkgs.nixlore.dev> <418238.patch.587c9559d089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418238#discussion_r2157556111
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -1,80 +1,55 @@
> [...]
> -  versionCheckHook,
> +  nix-update-script,
> +  pkg-config,
> +  openssl,
>  }:
> -
> -stdenv.mkDerivation (finalAttrs: {
> +rustPlatform.buildRustPackage rec {

I think we should use the `finalAttrs` pattern here.

The `finalAttrs` pattern will let you remove the `rec` keyword ([see its implementation in Nix](https://github.com/NixOS/nix/blob/2d1d81114d72ace89ce08cd3bc93f4eb27a2975d/src/libexpr/nixexpr.cc#L121)).

Why is this pattern preferred to `rec` ?

Let's take this simple code example:

```nix
mkDerivation rec {
   foo = 1;
   bar = foo + 1;
}
```

And then `.overrideAttrs(old: { foo = 2; })`, you'll get `{ foo = 2; bar = 2; }` while with `finalAttrs` pattern, it would work correctly because it's a real fixed point.

Let me share a couple of useful links regarding the `finalAttrs` pattern:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent examples of implementations: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aclosed+finalAttrs+pattern+

Feel free to reach out if you need some assistance.
