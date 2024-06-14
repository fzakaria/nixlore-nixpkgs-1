From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wstunnel: 9.6.2 -> 9.7.0
Date: Fri, 14 Jun 2024 23:04:57 +0000
Message-ID: <319516.rc1640429716@nixpkgs.nixlore.dev>
In-Reply-To: <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
References: <319516@nixpkgs.nixlore.dev> <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319516#discussion_r1640429716
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -126,95 +155,113 @@ let
> [...]
>        };
>  
> -      remoteToLocal = mkOption {
> +      remoteToLocal = lib.mkOption {
>          description = "Listen on remote and forwards traffic from local. Only tcp is supported";
> -        type = types.listOf (types.str);
> -        default = [];
> +        type = lib.types.listOf (lib.types.str);

```suggestion
        type = lib.types.listOf lib.types.str;
```
