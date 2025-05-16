From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: add allowBrokenPredicate
Date: Fri, 16 May 2025 20:12:25 +0000
Message-ID: <340081.rc2093623661@nixpkgs.nixlore.dev>
In-Reply-To: <340081.patch.89e5b47cde51@nixpkgs.nixlore.dev>
References: <340081@nixpkgs.nixlore.dev> <340081.patch.89e5b47cde51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340081#discussion_r2093623661
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -116,6 +116,21 @@ let
> [...]
> +  #   allowBrokenPredicate = pkg: builtins.elem (pkgs.lib.getName pkg) [ "hello" ];
> +  # }
> +  allowBrokenPredicate = config.allowBrokenPredicate or (x: false);
> +
> +  hasDeniedBroken = attrs:
> +    (attrs.meta.broken or false) &&
> +    !allowBroken &&
> +    !allowBrokenPredicate attrs;

```suggestion
  hasDeniedBroken =
    attrs: (attrs.meta.broken or false) && !allowBroken && !allowBrokenPredicate attrs;
```
