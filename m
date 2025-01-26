From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types.nix: allow CA paths in `pathInStore`
Date: Sun, 26 Jan 2025 23:43:08 +0000
Message-ID: <377007.rc1929895475@nixpkgs.nixlore.dev>
In-Reply-To: <377007.patch.06541776f26f@nixpkgs.nixlore.dev>
References: <377007@nixpkgs.nixlore.dev> <377007.patch.06541776f26f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377007#discussion_r1929895475
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -577,7 +577,10 @@ rec {
>        name = "pathInStore";
>        description = "path in the Nix store";
>        descriptionClass = "noun";
> -      check = x: isStringLike x && builtins.match "${builtins.storeDir}/[^.].*" (toString x) != null;
> +      # Note: `contentAddressed = true` derivations don't have a storeDir prefix:
> +      # nix-repl> hello.outPath
> +      #   "/1121rp0gvr1qya7hvy925g5kjwg66acz6sn1ra1hca09f1z5dsab"
> +      check = x: isStringLike x && builtins.match "${builtins.storeDir}/[^.].*|/[A-Za-z0-9]{52}.*" (toString x) != null;

- Match subpaths
- Do not match concatenations that aren't a subpath
- Require the nix32 encoding

```suggestion
      # Note: builtins.match behaves as `^...$`
      check = x: isStringLike x && builtins.match "${builtins.storeDir}/[^.].*|/[0123456789abcdfghijklmnpqrsvwxyz]{52}(/.*)?" (toString x) != null;
```
