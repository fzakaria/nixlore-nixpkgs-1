From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Thu, 27 Mar 2025 09:11:53 +0000
Message-ID: <393287.rc2016024768@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2013947220@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2013947220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2016024768
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -178,25 +243,31 @@ in
> [...]
> +      trace = mkOption {
> +        type = bool;
> +        default = cfg.debug;
> +        defaultText = literalExpression "false";
> +        example = true;
> +        description = "Whether to enable Xen debug tracing and logging for Domain 0.";
> +      };
> +      builderVerbosity = mkOption {

It's a little-bit indirect how this works for other bootloaders.

I just rechecked the code, and basically, here's the flow:
 - `config.trace` gets set to `true` (the default being false)
 - if `config.trace` is true `config.xenstored.log.level` gets set to `debug`
 - if `config.trace` is true, `config.boot.params` has `loglvl=all` and `guest_loglvl=all` added
 - the bootspec extension has a `params` key now which gets populated from `config.boot.params`
 - bootloaders which support the bootspec (in this case Limine) populate the multiboot parameters from the `params` key in the bootspec

So the TL;DR is that setting the `trace` flag should add the `loglvl=all` and `guest_loglvl=all` flags to the `cmdline` in the Limine boot config, as well as the original behaviour of the boot-builder script (for systemd-boot/EFI).

It also influences `xenstored` logging as well.
