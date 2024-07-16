From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddns-updater: Add module and update script
Date: Tue, 16 Jul 2024 23:06:48 +0000
Message-ID: <304624.rc1680153697@nixpkgs.nixlore.dev>
In-Reply-To: <304624.patch.61820de2d4d9@nixpkgs.nixlore.dev>
References: <304624@nixpkgs.nixlore.dev> <304624.patch.61820de2d4d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304624#discussion_r1680153697
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ddns-updater.nix b/nixos/modules/services/networking/ddns-updater.nix
> @@ -0,0 +1,51 @@
> [...]
> +    services.ddns-updater.environment = {
> +      LISTENING_ADDRESS = lib.mkDefault defaultEnv.LISTENING_ADDRESS;
> +    };
> +
> +    systemd.services.ddns-updater = {
> +      wantedBy = [ "multi-user.target" ];
> +      environment = cfg.environment // {
> +        DATADIR = "/var/lib/ddns-updater";

```suggestion
        DATADIR = "%S/ddns-updater";
```

See https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#Specifiers
