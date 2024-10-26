From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Octoprint: hardening and RFC 42
Date: Sat, 26 Oct 2024 10:00:49 +0000
Message-ID: <335827.rc1817748198@nixpkgs.nixlore.dev>
In-Reply-To: <335827.patch.eb505dd85c53@nixpkgs.nixlore.dev>
References: <335827@nixpkgs.nixlore.dev> <335827.patch.eb505dd85c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335827#discussion_r1817748198
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/octoprint.nix b/nixos/modules/services/misc/octoprint.nix
> @@ -68,25 +78,51 @@ in
> [...]
> +            plugins.curalegacy.cura_engine = mkDefault "${pkgs.curaengine_stable}/bin/CuraEngine";
> +            server.host = cfg.host;
> +            server.port = cfg.port;
> +            webcam.ffmpeg = mkDefault "${pkgs.ffmpeg.bin}/bin/ffmpeg";
> +          };
> +        };
>        };
> +      enableRaspberryPi = mkEnableOption "RaspberryPi specific hardware access rules";

```suggestion
      enableRaspberryPi = mkEnableOption "RaspberryPi specific hardware access rules" // {
        default = lib.versionOlder config.system.stateVersion "25.05";
      };
```
