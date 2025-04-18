From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 14:46:27 +0000
Message-ID: <399627.rc2050730573@nixpkgs.nixlore.dev>
In-Reply-To: <399627.rc2049800930@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.rc2049800930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2050730573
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

Example: https://github.com/NixOS/nixpkgs/blob/a85da4e2d5697230644a236b65f02ea6b4cd8a71/nixos/modules/services/video/frigate.nix#L169-L215

It requires the format type definition in the let block at the top. This one uses YAML, but yours needs to be JSON.

And take note how you can preset values through options in the config file.

Then render the config file by calling `format.generate "livekit.json" cfg.settings`.

Finally, the option description should mention the URL to a sample config or a config reference.
