From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/garage: Adding LoadCredential and default rpc_bind_addr
Date: Thu, 10 Oct 2024 08:04:15 +0000
Message-ID: <300100.rc1794923454@nixpkgs.nixlore.dev>
In-Reply-To: <300100.rc1794159668@nixpkgs.nixlore.dev>
References: <300100@nixpkgs.nixlore.dev> <300100.rc1794159668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300100#discussion_r1794923454
X-GitHub-Login: Scrumplex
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

Sorry, my point was that users could just use `systemd.services.garage.serviceConfig.LoadCredential = []` directly. I think this would be more valuable if there was an option to load the credential and set the env var at the same time.
For example:

```nix
{
  services.garage.credentialFiles = {
    GARAGE_RPC_SECRET_FILE = config.age.secrets.garage_rpc_secret.path;
    GARAGE_ADMIN_TOKEN_FILE = config.age.secrets.garage_admin_token.path;
    GARAGE_METRICS_TOKEN_FILE = config.age.secrets.garage_metrics_token.path;
  };
}
```

Perhaps the name of this option should be more descriptive, though. This was just an idea ^^
