From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Mon, 17 Feb 2025 15:35:19 +0000
Message-ID: <360151.rc1958431255@nixpkgs.nixlore.dev>
In-Reply-To: <360151.patch.90c8b98330cc@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev> <360151.patch.90c8b98330cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#discussion_r1958431255
X-GitHub-Login: JohnRTitor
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

Humm, as I understand it, `or` in Nix isn't actually `||`, but rather a fallback operator. If `config.android_sdk.accept_license` is undefined, it'll fallback to checking the env (with `--impure`).

But what about this scenario? Say: you have it disabled in your nixpkgs config, but still want to temporarily build this and you set this ENV var. It will still be unable to build in that case.
