From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Wed, 01 Jan 2025 09:16:55 +0000
Message-ID: <365493.rc1900356505@nixpkgs.nixlore.dev>
In-Reply-To: <365493.patch.3366b27e594b@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.patch.3366b27e594b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1900356505
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/fluent-bit.nix b/nixos/modules/services/monitoring/fluent-bit.nix
> @@ -0,0 +1,109 @@
> [...]
> +            "${cfg.package}/bin/fluent-bit"
> +            "--config ${configurationFile}"
> +          ];
> +          Restart = "always";
> +        }
> +        // (lib.optionalAttrs (cfg.graceLimit != null) {
> +          TimeoutStopSec = cfg.graceLimit;
> +        });

```suggestion
          TimeoutStopSec = lib.mkIf (cfg.graceLimit != null) cfg.graceLimit;
        };
```
