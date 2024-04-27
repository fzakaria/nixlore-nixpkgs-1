From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shiori: 1.5.5 -> 1.7.0
Date: Sat, 27 Apr 2024 07:20:13 +0000
Message-ID: <307123.rc1581749179@nixpkgs.nixlore.dev>
In-Reply-To: <307123.patch.d6cf181343c0@nixpkgs.nixlore.dev>
References: <307123@nixpkgs.nixlore.dev> <307123.patch.d6cf181343c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307123#discussion_r1581749179
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/shiori.nix b/nixos/modules/services/web-apps/shiori.nix
> @@ -78,7 +108,8 @@ in {
>          ProtectKernelTunables = true;
>  
>          RestrictNamespaces = true;
> -        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
> +        # Prevents shiori from connecting from UNIX socket.
> +        # RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];

```suggestion
        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" "AF_UNIX" ];
```
