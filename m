From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-resolved: add `Dns` option to allow users to use `DoT`.
Date: Sun, 08 Dec 2024 16:36:42 +0000
Message-ID: <362613.rc1874948980@nixpkgs.nixlore.dev>
In-Reply-To: <362613.patch.9fbd4b2548a6@nixpkgs.nixlore.dev>
References: <362613@nixpkgs.nixlore.dev> <362613.patch.9fbd4b2548a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362613#discussion_r1874948980
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -36,6 +38,17 @@ in
>        '';
>      };
>  
> +    services.resolved.dns = mkOption {
> +      default = null;
> +      # DoT over IPv6 seems to not work? 2620:fe::9#dns.quad9.net 2606:4700:4700::1111#one.one.one.one and 2001:4860:4860::8888#dns.google
> +      example = [ "9.9.9.9#dns.quad9.net" "1.1.1.1#one.one.one.one" "8.8.8.8#dns.google" ];
> +      type = types.nullOr (types.listOf types.str);

```suggestion
      type = types.listOf types.str;
```
