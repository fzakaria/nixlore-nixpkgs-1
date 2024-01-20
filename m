From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Sat, 20 Jan 2024 08:58:30 +0000
Message-ID: <278522.rc1460309540@nixpkgs.nixlore.dev>
In-Reply-To: <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1460309540
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -232,6 +232,60 @@ in {
> [...]
> +  /* Whether this nixpkgs is being used directly as a flake.
> +
> +     Note that this is not set for `import nixpkgs` from another flake; it is
> +     only set if using `nixpkgs.lib` or the `lib` flake.
> +
> +     Type: Bool
> +   */
> +  isFlake =

This isn't just about how it's loaded, but about an architectural property.

```suggestion
  /* Whether this is the `nixpkgs.lib` library (`nixpkgs` being the Nixpkgs flake), or just the Nixpkgs library.

     The name `lib` may refer to, among other things:
     - the Nixpkgs library, or
     - a `lib` attribute on any flake, which has the purpose of exposing functions that are relevant to the consumer of the flake.

     The Nixpkgs flake uniquely combines both roles, and does so by extending its traditional library of non-building functions with extra attributes, such as `nixos` and `nixosSystem`.

     Note that this is not set for `import nixpkgs` from another flake; it is
     only set if using `nixpkgs.lib` or the `lib` flake.

     Type: Bool
   */
  isFlakeLib =
```
