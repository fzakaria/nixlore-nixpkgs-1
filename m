From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor tailscale nginx-auth module
Date: Sat, 30 Mar 2024 18:42:05 +0000
Message-ID: <293954.rc1545476501@nixpkgs.nixlore.dev>
In-Reply-To: <293954.patch.3cf6c4ddb3e9@nixpkgs.nixlore.dev>
References: <293954@nixpkgs.nixlore.dev> <293954.patch.3cf6c4ddb3e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293954#discussion_r1545476501
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/tailscale-auth.nix b/nixos/modules/services/web-servers/nginx/tailscale-auth.nix
> @@ -52,66 +46,14 @@ in
>  
>    config = mkIf cfg.enable {
>      services.tailscale.enable = true;
> +    services.tailscaleAuth.enable = true;

```suggestion
    services.tailscaleAuth.enable = true;
```
Nit: Technically unnecessary as `tailscaleAuth` already enables tailscale.
