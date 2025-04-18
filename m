From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 00:52:42 +0000
Message-ID: <399627.rc2049800930@nixpkgs.nixlore.dev>
In-Reply-To: <399627.patch.d237673ba4c2@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.patch.d237673ba4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2049800930
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/livekit.nix b/nixos/modules/services/networking/livekit.nix
> @@ -0,0 +1,128 @@
> [...]
> +              rtc = {
> +                port_range_start = cfg.rtc.portRangeStart;
> +                port_range_end = cfg.rtc.portRangeEnd;
> +                use_external_ip = cfg.useExternalIP;
> +              };
> +            }
> +          )
> +        }";

If this is JSON, can we use `services.livekit.settings` (a freeform json type) with `pkgs.formats.json` instead?

The freeform type can hold options at the same nesting level as needed for the configuration, plus allow for additional settings, that we do not specify options for.

What is the reference for this configuration file?
