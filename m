From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Wed, 12 Mar 2025 20:53:59 +0000
Message-ID: <386513.rc1992277188@nixpkgs.nixlore.dev>
In-Reply-To: <386513.patch.e1e072bf0395@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.patch.e1e072bf0395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1992277188
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -439,13 +443,29 @@ let
> [...]
>          "unittestFlags"
>          "unittestFlagsArray"
>        ] attrs
> +      //
> +        lib.mapAttrs
> +          (
> +            name: value:
> +            lib.throwIf (attrs.${name} == [ ])

Based on the error message, should we also be checking `isList`?

```suggestion
            lib.throwIfNot (attrs.${name} == null || (lib.isList attrs.${name} && attrs.${name} != [ ]))
```

Maybe this is a bit excessive though? I'm fine with having a simpler impl.
