From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] komac: 2.2.1 -> 2.5.0 + add HeitorAugustoLN as a maintainer
Date: Fri, 23 Aug 2024 07:45:51 +0000
Message-ID: <329482.rc1728530061@nixpkgs.nixlore.dev>
In-Reply-To: <329482.patch.7034c34fd051@nixpkgs.nixlore.dev>
References: <329482@nixpkgs.nixlore.dev> <329482.patch.7034c34fd051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329482#discussion_r1728530061
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -7,32 +7,42 @@
> [...]
>    ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
>      darwin.apple_sdk.frameworks.SystemConfiguration
>    ];
>  
> +  env = {
> +    OPENSSL_NO_VENDOR = true;
> +    ZSTD_SYS_USE_PKG_CONFIG = true;

I can reproduce the yara-x checksum mismatch errors as same as your uploaded screenshot. 
So how about adding this environment variable? I can build in my NixOS after this change.

```suggestion
    ZSTD_SYS_USE_PKG_CONFIG = true;
    YRX_REGENERATE_MODULES_RS = "no";
```

https://github.com/VirusTotal/yara-x/blob/c34873e807a95ea2fc2154d6711044dadbcd76d8/.github/workflows/release.yaml#L205-L210
