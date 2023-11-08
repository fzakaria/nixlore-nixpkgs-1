From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.fromSource`: init
Date: Wed, 08 Nov 2023 01:06:40 +0000
Message-ID: <261732.rc1385831472@nixpkgs.nixlore.dev>
In-Reply-To: <261732.rc1385803710@nixpkgs.nixlore.dev>
References: <261732@nixpkgs.nixlore.dev> <261732.rc1385803710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261732#discussion_r1385831472
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -187,6 +188,24 @@ If a directory does not recursively contain any file, it is omitted from the sto
> [...]
> +  Example:
> +    fromSource (lib.sources.cleanSource ./.)
> +  */
> +  fromSource = source:
> +    if ! source._isLibCleanSourceWith or false || ! source ? origSrc || ! source ? filter then
> +      throw "lib.fileset.fromSource: Expected the argument to be a value produced from `lib.sources`, but got a ${typeOf source} instead."
> +    else if ! isPath source.origSrc then
> +      throw "lib.fileset.fromSource: Expected the argument to be source-like value of a local path."

"Very" good question unfortunately. Basically a path value or the "source attrset" returned by the `lib.sources` functions. Can we write introductions for sublibraries yet? It'd be great to have a sensible place to document the unique types of each sublibrary.
