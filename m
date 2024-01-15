From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Mon, 15 Jan 2024 20:06:27 +0000
Message-ID: <278522.rc1452712691@nixpkgs.nixlore.dev>
In-Reply-To: <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1452712691
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -232,6 +232,31 @@ in {
> [...]
> +     since pkgs.path is a path to nixpkgs rather than a string-with-context,
> +     and thus its usage typically, undesirably, results in copying this
> +     nixpkgs.
> +
> +     See: https://github.com/NixOS/nix/issues/5868
> +          https://github.com/NixOS/nix/issues/9428
> +  */
> +  nixpkgsStorePathString = if lib.trivial.inPureEvalMode || !(lib.strings.isStorePath (toString ../.))

Can you add some tests for this function? In particular verifying that it returns a string with string context, you can probably use `builtins.getContext` for this. Either `lib/tests/misc.nix` or a `lib/tests/trivial.sh` file if Nix is not good enough to do the testing.
