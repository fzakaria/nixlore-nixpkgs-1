From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: add mapCartesianProduct function
Date: Mon, 25 Mar 2024 21:15:40 +0000
Message-ID: <298680.rc1538249613@nixpkgs.nixlore.dev>
In-Reply-To: <298680.patch.fe2bead78b10@nixpkgs.nixlore.dev>
References: <298680@nixpkgs.nixlore.dev> <298680.patch.fe2bead78b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298680#discussion_r1538249613
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1999,4 +2017,8 @@ rec {
>    # DEPRECATED
>    zip = warn
>      "lib.zip is a deprecated alias of lib.zipAttrsWith." zipAttrsWith;
> +
> +  # DEPRECATED
> +  cartesianProductOfSets = warn

```suggestion
  cartesianProductOfSets = warnIf (isInOldestRelease 2405)
```

See https://github.com/NixOS/nixpkgs/issues/291939 why that's necessary
