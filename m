From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] innoextract: modernize, change source, adopt
Date: Fri, 11 Dec 2026 21:21:42 +0000
Message-ID: <600909.rc4894087867@nixpkgs.nixlore.dev>
In-Reply-To: <600909.patch.1785252d1fc7@nixpkgs.nixlore.dev>
References: <600909@nixpkgs.nixlore.dev> <600909.patch.1785252d1fc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600909#discussion_r4894087867
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211212142.p2eWQ30HcXF0MVu3OnG8_OgSondyq3MUZ1BdrgfFYdo@z>

> diff --git a/pkgs/by-name/in/innoextract/package.nix b/pkgs/by-name/in/innoextract/package.nix
> @@ -2,64 +2,73 @@
> [...]
>    ];
>  
> -  cmakeFlags = [ (lib.cmakeFeature "USE_LD" "mold") ];
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_DECRYPTION" true)
> +    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
> +    (lib.cmakeBool "USE_LZMA" true)
> +    (lib.cmakeFeature "USE_LD" "mold")

```suggestion
    (lib.cmakeFeature "USE_LD" "default")
```

mold is elf only, won't work on darwin.
