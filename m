From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddns-updater: Add module and update script
Date: Tue, 16 Jul 2024 23:07:51 +0000
Message-ID: <304624.rc1680154713@nixpkgs.nixlore.dev>
In-Reply-To: <304624.patch.61820de2d4d9@nixpkgs.nixlore.dev>
References: <304624@nixpkgs.nixlore.dev> <304624.patch.61820de2d4d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304624#discussion_r1680154713
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ddns-updater.nix b/nixos/modules/services/networking/ddns-updater.nix
> @@ -0,0 +1,51 @@
> [...]
> +      description = "Environment variables to be set for the ddns-updater service. DATADIR is ignored to enable using systemd DynamicUser. For full list see https://github.com/qdm12/ddns-updater";
> +      default = defaultEnv;
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.ddns-updater.environment = {
> +      LISTENING_ADDRESS = lib.mkDefault defaultEnv.LISTENING_ADDRESS;

```suggestion
      LISTENING_ADDRESS = lib.mkDefault ":8000";
```
