From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Sun, 24 Mar 2024 02:27:45 +0000
Message-ID: <294641.rc1536724074@nixpkgs.nixlore.dev>
In-Reply-To: <294641.rc1536699717@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev> <294641.rc1536699717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#discussion_r1536724074
X-GitHub-Login: devusb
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

This is a neat idea. It's pretty clean. Updated, thanks.
