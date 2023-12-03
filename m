From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: Add `imapAttrs` and `imapAttrs'`
Date: Sun, 03 Dec 2023 00:43:02 +0000
Message-ID: <270049.rc1412901177@nixpkgs.nixlore.dev>
In-Reply-To: <270049.patch.6d87d0454381@nixpkgs.nixlore.dev>
References: <270049@nixpkgs.nixlore.dev> <270049.patch.6d87d0454381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270049#discussion_r1412901177
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -523,6 +523,36 @@ rec {
>      listToAttrs (map (attr: f attr set.${attr}) (attrNames set));
>  
>  
> +  /* Like mapAttrs, but additionally taking a variable that
> +     will be automatically incremented, starting from 0.

I think each function should have its own description rather than relying on others. In this case it would be particularly annoying because `mapAttrs` isn't even documented in Nixpkgs (but rather just Nix). This should also be fixed at some point.

```suggestion
  /*
    Map the values of an attribute set to result of calling a function on each.
    The function gets three positional arguments:
    1. (Int) The attribute's alphabetical index, starting from `0`
    2. (String) The attribute's name
    3. (Any) The attribute's value
    
    This function is similar to [`builtins.mapAttrs`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-mapAttrs),
    but additionally passes the index to the function.
```

(also by formatting it this way, you can have even indentation in the entire doc comment!)

Same for `imapAttrs'`
