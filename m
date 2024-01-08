From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Mon, 08 Jan 2024 18:12:00 +0000
Message-ID: <278522.rc1445099013@nixpkgs.nixlore.dev>
In-Reply-To: <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1445099013
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -232,6 +232,30 @@ in {
> [...]
> +     This is different than pkgs.path in the case of flakes-based nixpkgs,
> +     since pkgs.path is a path to nixpkgs without derivation context, and thus
> +     its usage typically, undesirably, results in copying this nixpkgs.
> +
> +     See: https://github.com/NixOS/nix/issues/5868
> +          https://github.com/NixOS/nix/issues/9428
> +  */
> +  selfPath = if lib.trivial.inPureEvalMode || !(lib.strings.isStorePath (toString ../.))

Regarding the name:
- It's good that this value is in `lib` and not `pkgs`. There's no reason for `pkgs.path` to be in Nixpkgs.
  - We should consider moving `pkgs.path` to `lib` in the future, and in that case it should be obvious that it's closely related to `selfPath`
- `pkgs.path` is a path value, but `selfPath` is not a path value, but rather a string (that has a path in it). So it ending with `Path` is a bit misleading.
- The `self` word is kind of Flakes-specific, when it's also available without Flakes. In particular it can easily be confused with the overlay's self/super terminology.

How about `lib.trivial.nixpkgsStorePathString`? And then we could consider renaming `pkgs.path` to `lib.trivial.nixpkgsPath` in the future.
