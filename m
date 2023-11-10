From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.fromSource`: init
Date: Fri, 10 Nov 2023 18:54:02 +0000
Message-ID: <261732.rc1389782903@nixpkgs.nixlore.dev>
In-Reply-To: <261732.patch.e07e80e8419f@nixpkgs.nixlore.dev>
References: <261732@nixpkgs.nixlore.dev> <261732.patch.e07e80e8419f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261732#discussion_r1389782903
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -151,7 +153,12 @@ If a directory does not recursively contain any file, it is omitted from the sto
> [...]
>      in
>      if ! isPath root then
> -      if isStringLike root then
> +      if root ? _isLibCleanSourceWith then
> +        throw ''
> +          lib.fileset.toSource: `root` is a `lib.sources`-based value, but it should be a path instead.
> +              To use a `lib.sources`-based value, convert it to a file set using `lib.fileset.fromSource` and pass it as `fileset`.
> +              Note that this only works for sources created from paths.''

Any reason not to just call it for them?
