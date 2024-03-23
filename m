From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Sat, 23 Mar 2024 22:10:51 +0000
Message-ID: <294641.rc1536699717@nixpkgs.nixlore.dev>
In-Reply-To: <294641.patch.dd2c6f1840ff@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev> <294641.patch.dd2c6f1840ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#discussion_r1536699717
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sunshine.nix b/nixos/modules/services/networking/sunshine.nix
> @@ -0,0 +1,148 @@
> [...]
> +  generatePorts = port: offsets: map (offset: port + offset) offsets;
> +  defaultPort = 47989;
> +
> +  appsFormat = pkgs.formats.json { };
> +  settingsFormat = pkgs.formats.keyValue { };
> +
> +  appsFile = appsFormat.generate "apps.json" cfg.applications;
> +  configFile = settingsFormat.generate "sunshine.conf" (cfg.settings // (if cfg.applications.apps == [ ] then { } else { file_apps = appsFile; }));

Maybe we can make use of the module system here.

We could add the following block to `config` and simplify the line above by only looking at `cfg.settings`:

```nix
services.sunshine.settings.file_apps = mkIf (cfg.applications.apps != [ ]) appsFile;
```

This still throws an error if users change `services.sunshine.settings.file_apps` instead of silently ignoring the value.
