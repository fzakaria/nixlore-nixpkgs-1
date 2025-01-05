From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doh-server: init
Date: Sun, 05 Jan 2025 17:47:04 +0000
Message-ID: <371075.rc1903313604@nixpkgs.nixlore.dev>
In-Reply-To: <371075.patch.ac6178baa2b7@nixpkgs.nixlore.dev>
References: <371075@nixpkgs.nixlore.dev> <371075.patch.ac6178baa2b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371075#discussion_r1903313604
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/doh-server.nix b/nixos/modules/services/networking/doh-server.nix
> @@ -0,0 +1,156 @@
> [...]
> +      };
> +      default = { };
> +      description = "Configuration of doh-server in toml. See example in https://github.com/m13253/dns-over-https/blob/master/doh-server/doh-server.conf";
> +    };
> +
> +  };
> +
> +  config = lib.mkIf cfg.enable {

There's should be a way to specify a path to a config bypassing the settings option:
```suggestion
    configFile = lib.mkOption {
      type = lib.types.path;
      description = ''
        The config file for the doh-server.

        Setting this option will override any configuration applied by the `settings` option.
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    services.doh-server.configFile = lib.mkDefault (
      toml.generate "doh-server.conf" cfg.settings
    );
```
