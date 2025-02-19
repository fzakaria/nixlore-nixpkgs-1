From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Wed, 19 Feb 2025 05:37:33 +0000
Message-ID: <360151.rc1960981450@nixpkgs.nixlore.dev>
In-Reply-To: <360151.rc1958431255@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev> <360151.rc1958431255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#discussion_r1960981450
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

OK, yeah, I can actually repro that I think. (Edit) I believe that is somewhat intentional, the config is preferred over the environment variable.

```
$ export NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE=1
$ nix repl 
Nix 2.24.12
Type :? for help.
nix-repl> builtins.getEnv "NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE" 
"1"

nix-repl> with import ./. { config = { allowUnfree = true; android_sdk.accept_license = false; }; }; pkgs.androidenv.androidPkgs.androidsdk      
       error: --- android-sdk-license ---
       Terms and Conditions

       This is the Android Software Development Kit License Agreement

```
