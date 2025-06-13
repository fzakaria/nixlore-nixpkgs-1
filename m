From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm-status: use structured RFC42 style settings
Date: Fri, 13 Jun 2025 16:10:08 +0000
Message-ID: <416212.rc2145440564@nixpkgs.nixlore.dev>
In-Reply-To: <416212.patch.daf30d2fcd01@nixpkgs.nixlore.dev>
References: <416212@nixpkgs.nixlore.dev> <416212.patch.daf30d2fcd01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416212#discussion_r2145440564
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dwm-status.nix b/nixos/modules/services/misc/dwm-status.nix
> @@ -7,13 +7,9 @@
> [...]
> -    order = [${order}]
> -
> -    ${cfg.extraConfig}
> -  '';
> +  configFile = format.generate "dwm-status.toml" cfg.settings;
>  in
>  
>  {

```suggestion
{
  imports = [
    (lib.mkRenamedOptionModule [ "services" "dwm-status" "order" ] [ "services" "dwm-status" "settings" "order" ])
    (lib.mkRemovedOptionModule [ "services" "dwm-status" "extraConfig" ] "Use services.dwm-status.settings instead.")
  ];
```

You still have to check if the `order` stays consistent, if not it should also be `mkRemovedOptionModule`.
