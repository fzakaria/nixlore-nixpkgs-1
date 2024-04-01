From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/castopod: updated nixos test and module
Date: Mon, 01 Apr 2024 16:09:52 +0000
Message-ID: <292835.rc1546517710@nixpkgs.nixlore.dev>
In-Reply-To: <292835.patch.1bd3ab39c4f6@nixpkgs.nixlore.dev>
References: <292835@nixpkgs.nixlore.dev> <292835.patch.1bd3ab39c4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292835#discussion_r1546517710
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/castopod.nix b/nixos/modules/services/web-apps/castopod.nix
> @@ -278,7 +309,7 @@ in
>        };
>      };
>  
> -    users.users.${user} = lib.mapAttrs (name: lib.mkDefault) {
> +    users.users.${user} = lib.mapAttrs (_name: lib.mkDefault) {

```suggestion
    users.users.${user} = lib.mapAttrs (_: lib.mkDefault) {
```
