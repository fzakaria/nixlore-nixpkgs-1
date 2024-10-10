From: "tcheronneau" <tcheronneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/garage: Adding LoadCredential and default rpc_bind_addr
Date: Thu, 10 Oct 2024 07:48:00 +0000
Message-ID: <300100.rc1794896904@nixpkgs.nixlore.dev>
In-Reply-To: <300100.rc1794159668@nixpkgs.nixlore.dev>
References: <300100@nixpkgs.nixlore.dev> <300100.rc1794159668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300100#discussion_r1794896904
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -36,6 +36,12 @@ in
> [...]
>      };
> 
> +    systemdLoadCredential = mkOption {
> +      type = types.listOf types.str;
> +      default = [];
> +      description = "Optional load credential for systemd. Useful if you want to use sops or agenix to manage your secrets.";
> +    };
> +

It's not just passing the value. The point is to be able to pass a file. 
Here is an example that I'm using : 
```    
systemdLoadCredential = [
      "admin:${config.age.secrets.garage_admin_token.path}"
      "metrics:${config.age.secrets.garage_metrics_token.path}"
      "rpc:${config.age.secrets.garage_rpc_secret.path}"
];
    extraEnvironment = {
      GARAGE_RPC_SECRET_FILE = "%d/rpc";
      GARAGE_ADMIN_TOKEN_FILE = "%d/admin";
      GARAGE_METRICS_TOKEN_FILE = "%d/metrics";
    };
```
It allows you to pass the credential and the file containing the secrets. I did not find better solution to use agenix for the secrets.
