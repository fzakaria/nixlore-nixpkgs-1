From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Thu, 27 Jun 2024 06:34:51 +0000
Message-ID: <277531.rc1656536758@nixpkgs.nixlore.dev>
In-Reply-To: <277531.patch.727bfcd1e1ff@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.patch.727bfcd1e1ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1656536758
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portals/termfilechooser.nix b/nixos/modules/config/xdg/portals/termfilechooser.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +    systemd.user.services.xdg-desktop-portal-termfilechooser = {
> +      overrideStrategy = "asDropinIfExists";
> +
> +      serviceConfig.ExecStart = [
> +        ""
> +        "${cfg.package}/libexec/xdg-desktop-portal-termfilechooser --config=${configFile} --loglevel=${cfg.logLevel}"
> +      ];

Still missing the other part mentioned in https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1477348580:

```suggestion
      environment.etc."xdg/xdg-desktop-portal-termfilechooser/config".source = configFile;

      serviceConfig.ExecStart = [
        ""
        "${cfg.package}/libexec/xdg-desktop-portal-termfilechooser --loglevel=${cfg.logLevel}"
      ];
```
