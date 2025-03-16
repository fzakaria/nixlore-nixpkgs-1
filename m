From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Sun, 16 Mar 2025 10:51:07 +0000
Message-ID: <386513.rc1997557791@nixpkgs.nixlore.dev>
In-Reply-To: <386513.rc1992277188@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.rc1992277188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1997557791
X-GitHub-Login: wolfgangwalther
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

IIUC, the idea here is to prevent the empty list explicitly, because it just doesn't make sense to enable the check phase, but not enable any tests with it.

> Such verbose constraint has an additional impact of enforcing list-based specifications (instead of space-separated strings or empty strings) when `__structuredAttrs = false`,

If you wanted to support space-separated strings, you'd also have to check that the attribute is not an empty string, right? Because that would equally make no sense.

However, I think the concept of space-separated strings in the context of structuredAttrs is mostly about the bash side of things. I don't think we need to support space separated strings on the nix side.

That being said, my undestanding is, that this check is not about a type system / validation, but only about eliminating the "illegal" case. Otherwise, we'd have to do the same kinds of checks on all the `disabledXXX` as well.

Thus: I think we should keep the check simple and don't check for `isList`.
