From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Wed, 19 Feb 2025 02:01:55 +0000
Message-ID: <360151.rc1960840959@nixpkgs.nixlore.dev>
In-Reply-To: <360151.rc1958431255@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev> <360151.rc1958431255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#discussion_r1960840959
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
> @@ -16,7 +16,10 @@
>      config.allowUnfree = true;
>    },
>  
> -  config ? pkgs.config
> +  config ? pkgs.config,
> +  # You probably need to set it to true to express consent.
> +  licenseAccepted ?
> +    config.android_sdk.accept_license or (builtins.getEnv "NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE" == "1"),

It works due to the two levels of defaulting but you have to override:

```
nix-repl> let config.android_sdk.accept_license = false; f = { licenseAccepted ? config.android_sdk.accept_license or (builtins.getEnv "NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE" == "1") }: licenseAccepted; in f {}
false

nix-repl> let config.android_sdk.accept_license = false; f = { licenseAccepted ? config.android_sdk.accept_license or (builtins.getEnv "NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE" == "1") }: licenseAccepted; in f { licenseAccepted = true; }
true

nix-repl> let config.android_sdk.accept_license = true; f = { licenseAccepted ? config.android_sdk.accept_license or (builtins.getEnv "NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE" == "1") }: licenseAccepted; in f { }
true
```
