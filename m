From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Tue, 01 Apr 2025 13:25:04 +0000
Message-ID: <395160.rc2022853165@nixpkgs.nixlore.dev>
In-Reply-To: <395160.patch.e5ac84e29c4b@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev> <395160.patch.e5ac84e29c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#discussion_r2022853165
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1208,6 +1208,98 @@ rec {
> [...]
> +    cond:
> +    f:
> +    set:
> +    let
> +      recurse = path:
> +        mapAttrsToList
> +          (name: value:
> +            if isAttrs value && cond value

could also take the current path and/or the name.
```suggestion
            if isAttrs value && cond (path ++ [ name ]) value
```
