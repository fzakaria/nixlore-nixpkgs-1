From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Wed, 03 Jan 2024 22:05:39 +0000
Message-ID: <264552.rc1441007837@nixpkgs.nixlore.dev>
In-Reply-To: <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1441007837
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/watchdogd.nix b/nixos/modules/services/monitoring/watchdogd.nix
> @@ -0,0 +1,113 @@
> [...]
> +      description = ''
> +        The critical watermark level. Alert sent to log, followed by reboot or script action.
> +      '';
> +    };
> +  };
> +in {
> +  options.services.watchdogd = {
> +    enable = mkEnableOption "Advanced system & process supervisor";

`mkEnableOption` is a bit weird, because it adds `Whether to enable ${desc}.` as the description. In order for this not to become `Whether to enable Advanced system & process supervisor.`, I think we should change it up. How about this?

```suggestion
    enable = mkEnableOption "watchdogd, an advanced system & process supervisor";
```
