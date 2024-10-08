From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_46_=E2=86=92_47?=
Date: Tue, 08 Oct 2024 11:26:17 +0000
Message-ID: <333911.rc1791697615@nixpkgs.nixlore.dev>
In-Reply-To: <333911.patch.c0a9799ad117@nixpkgs.nixlore.dev>
References: <333911@nixpkgs.nixlore.dev> <333911.patch.c0a9799ad117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333911#discussion_r1791697615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/tinysparql.nix b/nixos/modules/services/desktops/gnome/tinysparql.nix
> @@ -0,0 +1,80 @@
> [...]
> +    environment.systemPackages = [ pkgs.tinysparql ];
> +
> +    services.dbus.packages = [ pkgs.tinysparql ];
> +
> +    systemd.packages = [ pkgs.tinysparql ];
> +
> +  };
> +

```suggestion
  options = {
    services.gnome.tinysparql = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = ''
          Whether to enable TinySPARQL services, a search engine,
          search tool and metadata storage system.
        '';
      };
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.tinysparql ];

    services.dbus.packages = [ pkgs.tinysparql ];

    systemd.packages = [ pkgs.tinysparql ];
  };
```
Especially those ### comments are legacy and can be removed/not added new with good conscience
