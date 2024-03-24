From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Sun, 24 Mar 2024 20:24:01 +0000
Message-ID: <294641.rc1536904555@nixpkgs.nixlore.dev>
In-Reply-To: <294641.patch.dd2c6f1840ff@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev> <294641.patch.dd2c6f1840ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#discussion_r1536904555
X-GitHub-Login: SuperSandro2000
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

```suggestion
    services.sunshine.settings.file_apps = mkIf (cfg.applications.apps != [ ]) appsFile;
```
