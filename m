From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/darkhttpd: change listening address default to ::1
Date: Tue, 19 Nov 2024 21:49:28 +0000
Message-ID: <353402.rc1849099829@nixpkgs.nixlore.dev>
In-Reply-To: <353402.patch.a3c7995a04d5@nixpkgs.nixlore.dev>
References: <353402@nixpkgs.nixlore.dev> <353402.patch.a3c7995a04d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353402#discussion_r1849099829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/darkhttpd.nix b/nixos/modules/services/web-servers/darkhttpd.nix
> @@ -27,11 +27,11 @@ in {
>      };
>  
>      address = mkOption {
> -      default = "127.0.0.1";
> +      default = "::1";

```suggestion
      default = if config.networking.enableIPv6 then "::1" else "127.0.0.1";
      defaultText = lib.literalExpresison ''if config.networking.enableIPv6 then "::1" else "127.0.0.1"'';
```
