From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.minio-hs: Use crypton-connection instead of unmaintained connection
Date: Tue, 19 Mar 2024 09:06:09 +0000
Message-ID: <297120.rc1529979547@nixpkgs.nixlore.dev>
In-Reply-To: <297120.patch.feb6862d5058@nixpkgs.nixlore.dev>
References: <297120@nixpkgs.nixlore.dev> <297120.patch.feb6862d5058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297120#discussion_r1529979547
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2409,11 +2409,19 @@ self: super: {
> [...]
>    minio-hs = overrideCabal (drv: {
>      testFlags = [
>        "-p" "!/Test mkSelectRequest/"
>      ] ++ drv.testFlags or [];
> -  }) super.minio-hs;
> +    patches = drv.patches or [ ] ++ [
> +      (pkgs.fetchpatch {
> +        name = "use-crypoton-connection.patch";

```suggestion
        name = "use-crypton-connection.patch";
```
