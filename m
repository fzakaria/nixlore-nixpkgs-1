From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Wed, 01 Nov 2023 03:19:14 +0000
Message-ID: <264552.rc1378353482@nixpkgs.nixlore.dev>
In-Reply-To: <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1378353482
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/watchdogd.nix b/nixos/modules/services/monitoring/watchdogd.nix
> @@ -0,0 +1,128 @@
> [...]
> +
> +    safeExit = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = ''
> +        With safeExit enabled, the daemon will ask the driver to disable the WDT before exiting.
> +        However, some WDT drivers (or HW) may not support this
> +        Defaults to true.

Some of these abbreviations are a bit hard to follow. WDT is probably fine, as it seems to be a shorthand used for this program (assuming WatchDogTimer?), but I think `HW` is a bit unnecessary.

```suggestion
        With {var}`safeExit` enabled, the daemon will ask the driver to disable the WDT before exiting.
        However, some WDT drivers (or hardware) may not support this
```
