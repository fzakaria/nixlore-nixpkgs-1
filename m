From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] doc: autogenerate python interpreter table
Date: Tue, 21 May 2024 15:34:06 +0000
Message-ID: <313408.rc1608540086@nixpkgs.nixlore.dev>
In-Reply-To: <313408.patch.69ac259e40ac@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev> <313408.patch.69ac259e40ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408#discussion_r1608540086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/python-interpreter-table/collect-data/nix/filters.nix b/doc/doc-support/python-interpreter-table/collect-data/nix/filters.nix
> @@ -0,0 +1,26 @@
> [...]
> +let
> +  aliasFilterWithExcludes = excludeList: pkgKey:
> +    let
> +      inherit (lib.strings) removePrefix toIntBase10;
> +      # It's faster to prepend a 0 and call `toIntBase10` than to check if the suffix is ""
> +      nameSuffix = "0" + (removePrefix "python" (removePrefix "pypy" pkgKey));
> +    in
> +      ((lib.strings.hasPrefix "python" pkgKey) || (lib.strings.hasPrefix "pypy" pkgKey)) &&

```suggestion
      inherit (lib) hasPrefix removePrefix toIntBase10;
      # It's faster to prepend a 0 and call `toIntBase10` than to check if the suffix is ""
      nameSuffix = "0" + (removePrefix "python" (removePrefix "pypy" pkgKey));
    in
      ((hasPrefix "python" pkgKey) || (hasPrefix "pypy" pkgKey)) &&
```
