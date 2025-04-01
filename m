From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Tue, 01 Apr 2025 13:50:43 +0000
Message-ID: <395160.rc2022902445@nixpkgs.nixlore.dev>
In-Reply-To: <395160.rc2022853165@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev> <395160.rc2022853165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#discussion_r2022902445
X-GitHub-Login: illdefined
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

That’s a good idea. Applied as suggested.
