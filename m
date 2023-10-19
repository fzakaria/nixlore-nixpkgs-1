From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-language-server: allow specifying a set of formatters that should be included
Date: Thu, 19 Oct 2023 23:21:59 +0000
Message-ID: <261848.rc1366230328@nixpkgs.nixlore.dev>
In-Reply-To: <261848.patch.77908eaac0b3@nixpkgs.nixlore.dev>
References: <261848@nixpkgs.nixlore.dev> <261848.patch.77908eaac0b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261848#discussion_r1366230328
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
> @@ -13,9 +78,44 @@
> [...]
> +      # remove nulls from a list
> +      stripNulls = lib.filter (x: x != null);
> +
> +      # remove all unwanted dependencies of formatters we don’t want
> +      stripDeps = overrideCabal (drv: {
> +        libraryHaskellDepends = lib.pipe (drv.libraryHaskellDepends or []) [
> +          stripNulls
> +          (nullElems (dep: lib.elem dep.pname deps))

Aren't these upside down? You want to first mark the relevant elements as null, and then remove the nulls right?

I would maybe suggest using foldl for this kind of operation, but I'm unsure if that would cause a bunch more allocations than this technique, or if they are equally heavy.
