From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add getFirstOutput
Date: Sat, 20 Jul 2024 20:49:26 +0000
Message-ID: <327114.rc1685533929@nixpkgs.nixlore.dev>
In-Reply-To: <327114.patch.98384afab5a1@nixpkgs.nixlore.dev>
References: <327114@nixpkgs.nixlore.dev> <327114.patch.98384afab5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327114#discussion_r1685533929
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1798,6 +1799,51 @@ rec {
> [...]
> +    ```nix
> +    getFirstOutput [ "include" "dev" ] pkgs.openssl
> +    => "/nix/store/00000000000000000000000000000000-openssl-1.0.1r-dev"
> +    ```
> +
> +    :::
> +  */
> +  getFirstOutput =

How about this implementation, which is shorter, doesn’t scan the entire list, and maintains the `out` fallback of `lib.getOutput`?

```
  getFirstOutput = candidates: pkg:
    if pkg.outputSpecified or false then
      pkg
    else
      pkg.${lib.findFirst (builtins.hasAttr pkg) "out" candidates} or pkg
```
