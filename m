From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xen-guest-agent: 0.3.0 -> 0.4.0-unstable-2024-05-31
Date: Fri, 16 Aug 2024 16:47:40 +0000
Message-ID: <332306.rc1720081083@nixpkgs.nixlore.dev>
In-Reply-To: <332306.rc1719528207@nixpkgs.nixlore.dev>
References: <332306@nixpkgs.nixlore.dev> <332306.rc1719528207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332306#discussion_r1720081083
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen-guest-agent/package.nix b/pkgs/by-name/xe/xen-guest-agent/package.nix
> @@ -3,29 +3,32 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-XWDDzSu88zCIwMuvkFjCb98DzXHvW2IP9u3EbpAMIgw=";
> +  cargoHash = "sha256-JsL9/kDsVFx/AC0FXbBLvk9r7Q+daL8lvqli1fE0OE8=";
>  
>    env = {
>      LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
> +    PKG_CONFIG_PATH = "${xen-slim.dev}/lib/pkgconfig";

Turns out the majority of the environment variables weren't needed. Thanks!
