From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce warning spam from `nix search`
Date: Mon, 02 Dec 2024 17:49:13 +0000
Message-ID: <355271.rc1866325092@nixpkgs.nixlore.dev>
In-Reply-To: <355271.rc1866321445@nixpkgs.nixlore.dev>
References: <355271@nixpkgs.nixlore.dev> <355271.rc1866321445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355271#discussion_r1866325092
X-GitHub-Login: roberth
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
> +      drvToWrap = filterAttrs (name: value: !builtins.elem name [ "meta" "name" "type" ]) drv;

Oh looks like we're waiting for ofborg anyway.
May as well apply this then, but probably `removeAttrs` isn't in scope, so it's not just a suggestion commit.
