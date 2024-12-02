From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce warning spam from `nix search`
Date: Mon, 02 Dec 2024 19:04:59 +0000
Message-ID: <355271.rc1866461255@nixpkgs.nixlore.dev>
In-Reply-To: <355271.patch.cf9805af62a0@nixpkgs.nixlore.dev>
References: <355271@nixpkgs.nixlore.dev> <355271.patch.cf9805af62a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355271#discussion_r1866461255
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -206,4 +208,38 @@ in
> [...]
> +    ```
> +
> +    :::
> +  */
> +  warnOnInstantiate =
> +    msg: drv:
> +    let
> +      drvToWrap = removeAttrs [ "meta" "name" "type" ] drv;

Whoops, should be

```suggestion
      drvToWrap = removeAttrs drv [ "meta" "name" "type" ];
```
