From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Sat, 21 Jun 2025 11:35:54 +0000
Message-ID: <413892.rc2160013010@nixpkgs.nixlore.dev>
In-Reply-To: <413892.rc2133078276@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev> <413892.rc2133078276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#discussion_r2160013010
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
> @@ -39,6 +39,64 @@ let
> [...]
> +        transposed;
> +
> +      /**
> +        Given a list of file names, return a list of test derivations for `nix-build`.
> +
> +        This is like `filter`, but solves the problem that `nix-build` ignores attributes with `.` in their names.
> +      */
> +      filterForNixBuild = paths: lib.concatMap lib.attrValues (lib.attrValues (filter paths));

> but it might convey the intention more clearly:

It somewhat blurs the intent, because it's two layers and not something arbitrarily deep.
I'll add:

```nix
      # Two calls to `attrValues` because we have exactly two layers to flatten.
```
