From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types.nix: allow CA paths in `pathInStore`
Date: Sun, 26 Jan 2025 23:37:47 +0000
Message-ID: <377007.rc1929894661@nixpkgs.nixlore.dev>
In-Reply-To: <377007.patch.06541776f26f@nixpkgs.nixlore.dev>
References: <377007@nixpkgs.nixlore.dev> <377007.patch.06541776f26f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377007#discussion_r1929894661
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

You meant to refer to the outputs.
Content addressed _store derivations_ have a storeDir prefix as usual (with the possible exception of RFC 92 derivations which are both outputs and derivations).

```suggestion
      # Note: `contentAddressed = true` derivation outputs are placeholders, which don't have a storeDir prefix:
```
