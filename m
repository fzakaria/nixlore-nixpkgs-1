From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 2.1.2 -> 2.2.2
Date: Fri, 28 Mar 2025 14:16:56 +0000
Message-ID: <391733.rc2018769327@nixpkgs.nixlore.dev>
In-Reply-To: <391733.patch.d6ff4388b202@nixpkgs.nixlore.dev>
References: <391733@nixpkgs.nixlore.dev> <391733.patch.d6ff4388b202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391733#discussion_r2018769327
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
> @@ -29,7 +30,19 @@ rustPlatform.buildRustPackage {
>      OPENSSL_NO_VENDOR = 1;
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/clash-verge-rev/clash-verge-rev/commit/16d4f9fe7ee95b7312a10bf216c818c3e144dea7.patch";
> +      hash = "sha256-FQHm1jjo0W1IokMDJGWVMVV9DWItG1prX+TIysL12DA=";
> +    })

```suggestion
    # Reason for including this patch, what it is.
    (fetchpatch {
      name = "short-patch-name";
      url = "https://github.com/clash-verge-rev/clash-verge-rev/commit/16d4f9fe7ee95b7312a10bf216c818c3e144dea7.patch";
      hash = "sha256-FQHm1jjo0W1IokMDJGWVMVV9DWItG1prX+TIysL12DA=";
    })
```
