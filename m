From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Filebrowser service
Date: Fri, 10 May 2024 20:52:22 +0000
Message-ID: <306615.rc1597221005@nixpkgs.nixlore.dev>
In-Reply-To: <306615.patch.1bb59ab0e1d4@nixpkgs.nixlore.dev>
References: <306615@nixpkgs.nixlore.dev> <306615.patch.1bb59ab0e1d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306615#discussion_r1597221005
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/filebrowser.nix b/nixos/modules/services/misc/filebrowser.nix
> @@ -0,0 +1,89 @@
> [...]
> +        description = "Open ports in firewall for Filebrowser web interface";
> +      };
> +      package = lib.mkPackageOption pkgs "filebrowser" { };
> +      user = lib.mkOption {
> +        type = lib.types.str;
> +        default = "filebrowser";
> +        description = "User under which Filebrowser runs";
> +      };

I would reorder the optins like this.
This way `enable` and `package` are at the top and `user` and `group` are next to each other.
```suggestion
      enable = lib.mkEnableOption "Filebrowser";
      package = lib.mkPackageOption pkgs "filebrowser" { };
      dataDir = lib.mkOption {
        type = lib.types.str;
        default = "/var/lib/filebrowser";
        description = "Directory where Filebrowser stores its data files";
      };
      user = lib.mkOption {
        type = lib.types.str;
        default = "filebrowser";
        description = "User under which Filebrowser runs";
      };
      group = lib.mkOption {
        type = lib.types.str;
        default = "filebrowser";
        description = "Group under which Filebrowser runs";
      };
      listenAddress = lib.mkOption {
        type = lib.types.str;
        default = "0.0.0.0";
        description = "Address that Filebrowser will bind to";
      };
      listenPort = lib.mkOption {
        type = lib.types.port;
        default = 5983;
        description = "Port that Filebrowser will bind to";
      };
      openFirewall = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = "Open ports in firewall for Filebrowser web interface";
      };
```
