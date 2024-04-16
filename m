From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ssh3: init at 0.1.7, nixos/ssh3: init
Date: Tue, 16 Apr 2024 16:03:39 +0000
Message-ID: <274704.rc1567617921@nixpkgs.nixlore.dev>
In-Reply-To: <274704.patch.43c45f828393@nixpkgs.nixlore.dev>
References: <274704@nixpkgs.nixlore.dev> <274704.patch.43c45f828393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274704#discussion_r1567617921
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/ssh3-server.nix b/nixos/modules/services/networking/ssh/ssh3-server.nix
> @@ -0,0 +1,94 @@
> +{ pkgs, config, lib, ... }:
> +let
> +  inherit (lib) mkEnableOption mkOption mkPackageOptionMD mkIf types;
> +  cfg = config.services.ssh3-server;
> +  acmeDirectory = config.security.acme.certs."${cfg.domain}".directory;

```suggestion
  acmeDirectory = config.security.acme.certs.${cfg.domain}.directory;
```
