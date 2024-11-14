From: "sebaszv" <sebaszv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: add `flattenAttrs` function
Date: Thu, 14 Nov 2024 02:25:12 +0000
Message-ID: <354874.rc1841472850@nixpkgs.nixlore.dev>
In-Reply-To: <354874.rc1838484120@nixpkgs.nixlore.dev>
References: <354874@nixpkgs.nixlore.dev> <354874.rc1838484120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354874#discussion_r1841472850
X-GitHub-Login: sebaszv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -823,6 +823,57 @@ rec {
> [...]
> +            if (lib.isAttrs v)
> +            then flattenAttrs v
> +            else { ${n} = v; };
> +        in
> +        acc // x;
> +
> +      initAcc = { };
> +      initList = lib.attrNames attrs;

Done.
