From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-language-server: allow specifying a set of formatters that should be included
Date: Fri, 20 Oct 2023 09:22:26 +0000
Message-ID: <261848.rc1366715415@nixpkgs.nixlore.dev>
In-Reply-To: <261848.rc1366230328@nixpkgs.nixlore.dev>
References: <261848@nixpkgs.nixlore.dev> <261848.rc1366230328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261848#discussion_r1366715415
X-GitHub-Login: Profpatsch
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

No, the existing list already has nulls, which I need to strip out first. Granted, I create more nulls afterwards, I should probably just filter instead.
