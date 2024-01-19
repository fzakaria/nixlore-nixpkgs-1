From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Fri, 19 Jan 2024 00:56:42 +0000
Message-ID: <278522.rc1458159402@nixpkgs.nixlore.dev>
In-Reply-To: <278522.rc1452712691@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.rc1452712691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1458159402
X-GitHub-Login: lf-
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

Yep, done. It's hard to test the flake side automatically (perhaps we should have checks in the nixpkgs flake) but that has been tested manually and it is so trivial I can't imagine it breaking.
