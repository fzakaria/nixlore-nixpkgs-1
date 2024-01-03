From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Wed, 03 Jan 2024 23:47:39 +0000
Message-ID: <264552.rc1441102809@nixpkgs.nixlore.dev>
In-Reply-To: <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1441102809
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/watchdogd.nix b/nixos/modules/services/monitoring/watchdogd.nix
> @@ -0,0 +1,121 @@
> [...]
> +      description = ''
> +        The high watermark level. Alert sent to log.
> +      '';
> +    } // optionalAttrs (defWarn != null) {
> +      default = defWarn;
> +    };
> +    critical = mkOption {
> +      type = types.ints.unsigned;

On second thought, these two cannot have this type. We even set their defaults to be floats. I'm unsure if they will break without the `.0` suffix on ints.

```suggestion
      type = types.numbers.nonnegative;
      description = ''
        The high watermark level. Alert sent to log.
      '';
    } // optionalAttrs (defWarn != null) {
      default = defWarn;
    };
    critical = mkOption {
      type = types.numbers.nonnegative;
```
