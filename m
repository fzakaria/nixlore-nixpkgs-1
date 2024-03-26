From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Tue, 26 Mar 2024 01:46:55 +0000
Message-ID: <294641.rc1538485124@nixpkgs.nixlore.dev>
In-Reply-To: <294641.rc1536904555@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev> <294641.rc1536904555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#discussion_r1538485124
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sunshine.nix b/nixos/modules/services/networking/sunshine.nix
> @@ -0,0 +1,156 @@
> [...]
> +          };
> +        };
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.sunshine.settings.file_apps = mkIf (cfg.applications.apps != [ ]) "${appsFile}";

This doesn't actually work -- when done without string interpolation it throws
```
       error: A definition for option `services.sunshine.settings.file_apps' is not of type `atom (null, bool, int, float or string)'. Definition values:
       - In `/nix/store/l6qnp1c8a5qr3iy8qmnjr0dj0awdcwrm-source/nixos/modules/services/networking/sunshine.nix': <derivation apps.json>
```
Think this is because of
```
settingsFormat = pkgs.formats.keyValue { };
```
not accepting the datatype without string interpolation as one of the allowed types for `keyValue`.
