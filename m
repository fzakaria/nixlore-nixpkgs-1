From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadowsocks: add `package` option
Date: Thu, 22 May 2025 18:04:37 +0000
Message-ID: <407592.rc2103129723@nixpkgs.nixlore.dev>
In-Reply-To: <407592.patch.ea143853351c@nixpkgs.nixlore.dev>
References: <407592@nixpkgs.nixlore.dev> <407592.patch.ea143853351c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407592#discussion_r2103129723
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shadowsocks.nix b/nixos/modules/services/networking/shadowsocks.nix
> @@ -48,14 +64,27 @@ in
>          '';
>        };
>  
> +      package = mkPackageOption pkgs "Shadowsocks" {
> +        default = "shadowsocks-libev";
> +        example = "services.shadowsocks.package = pkgs.shadowsocks-libev";
> +        extraDescription = "Shadowsocks implementation package to use.";

Does `mkPackageOption` not accept `description`?
```suggestion
        description = "Shadowsocks implementation package to use.";
```
