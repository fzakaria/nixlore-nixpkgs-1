From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Sun, 12 Oct 2025 15:58:46 +0000
Message-ID: <380731.rc2424445654@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc2424220951@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc2424220951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r2424445654
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,114 @@
> [...]
> +      description = ''
> +        Extra packages to add to beszel path (such as nvidia-smi or rocm-smi).
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.beszel-agent = {

Yeah, most of the config options are done through the environment variables. I just read-up on how to set it up and came with the following snipper:
```nix
environment = lib.mkOption {
  type = lib.types.submodule {
    freeformType = with lib.types; attrsOf anything;
    options = {
      EXTRA_FILESYSTEMS = lib.mkOption {
        type = lib.types.str;
        default = "";
        example = ''
          lib.strings.concatStringsSep "," [
            "sdb"
            "sdc1"
            "mmcblk0"
            "/mnt/network-share"
          ];
        '';
        description = ''
          Comma separated list of additional filesystems to monitor extra disks.
          See <https://beszel.dev/guide/additional-disks>.
        '';
      };
      KEY = lib.mkOption {
        type = lib.types.nullOr lib.types.str;
        default = null;
        description = ''
          Public SSH key(s) to use for authentication. Provided in the hub.
        '';
      };
      KEY_FILE = lib.mkOption {
        type = lib.types.nullOr lib.types.path;
        default = null;
        description = ''
          Public SSH key(s) from a file instead of an environment variable. Provided in the hub.
        '';
      };
      TOKEN = lib.mkOption {
        type = lib.types.nullOr lib.types.str;
        default = null;
        description = ''
          WebSocket registration token. Provided in the hub.
        '';
      };
      TOKEN_FILE = lib.mkOption {
        type = lib.types.nullOr lib.types.path;
        default = null;
        description = ''
          WebSocket token from a file instead of an environment variable. Provided in the hub.
        '';
      };
    };
  };
  default = { };
  description = ''
    Environment variables for configuring the beszel-agent service.
    This field will end up public in /nix/store, for secret values use `environmentFile`.
  '';
};
```
