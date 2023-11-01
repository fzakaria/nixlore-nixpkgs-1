From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Wed, 01 Nov 2023 03:31:43 +0000
Message-ID: <264552.rc1378358533@nixpkgs.nixlore.dev>
In-Reply-To: <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1378358533
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/watchdogd.nix b/nixos/modules/services/monitoring/watchdogd.nix
> @@ -0,0 +1,128 @@
> [...]
> +    warning = mkOption {
> +      type = types.int;
> +      description = ''
> +        The high watermark level. Alert sent to log.
> +      '';
> +    };
> +    critical = mkOption {
> +      type = types.int;

I must say I'm not entirely sure what these options are, but I'm assuming they're not supposed to be negative numbers

```suggestion
      type = types.ints.unsigned;
      description = ''
        The high watermark level. Alert sent to log.
      '';
    };
    critical = mkOption {
      type = types.ints.unsigned;
```
