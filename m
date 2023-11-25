From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frankenphp: init at 1.0.0-rc3
Date: Sat, 25 Nov 2023 16:39:51 +0000
Message-ID: <268665.rc1405165605@nixpkgs.nixlore.dev>
In-Reply-To: <268665.patch.ee3810a1c98a@nixpkgs.nixlore.dev>
References: <268665@nixpkgs.nixlore.dev> <268665.patch.ee3810a1c98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268665#discussion_r1405165605
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frankenphp/package.nix b/pkgs/by-name/fr/frankenphp/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +, phpOverrideArgs ? {}
> +}:
> +
> +let
> +  phpEmbedWithZts = php.override {
> +    embedSupport = true;
> +    ztsSupport = true;
> +  } // (lib.filterAttrs (n: v: !(builtins.elem n [ "embedSupport" "ztsSupport" ])) phpOverrideArgs);

I don't think/know if this line is really needed as `embedSupport` and `ztsSupport` will always be enabled, and `phpOverrideArgs` can be replaced by the user as he can override himself php.
