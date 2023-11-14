From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `fileset.fileFilter`: Restrict second argument to paths
Date: Tue, 14 Nov 2023 19:07:40 +0000
Message-ID: <267384.rc1393125964@nixpkgs.nixlore.dev>
In-Reply-To: <267384.patch.1c3eb9eff1b8@nixpkgs.nixlore.dev>
References: <267384@nixpkgs.nixlore.dev> <267384.patch.1c3eb9eff1b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267384#discussion_r1393125964
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -321,14 +321,24 @@ in {
> [...]
>        throw ''
> -        lib.fileset.fileFilter: First argument is of type ${typeOf predicate}, but it should be a function.''
> +        lib.fileset.fileFilter: First argument is of type ${typeOf predicate}, but it should be a function instead.''
> +    else if ! isPath path then
> +      if path._type or "" == "fileset" then
> +        throw ''
> +          lib.fileset.fileFilter: Second argument is a file set, but it should be a path instead.
> +              If you need to filter files in a file set, use `intersection fileset (fileFilter pred ./.)` instead.''

```suggestion
          If you need to filter files in a file set, use `intersection fileset (fileFilter pred ./.)` instead.''
```
