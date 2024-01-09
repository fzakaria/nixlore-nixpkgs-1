From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acpid: refactor and add initrd support
Date: Tue, 09 Jan 2024 21:56:15 +0000
Message-ID: <277898.rc1446657692@nixpkgs.nixlore.dev>
In-Reply-To: <277898.rc1446646071@nixpkgs.nixlore.dev>
References: <277898@nixpkgs.nixlore.dev> <277898.rc1446646071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277898#discussion_r1446657692
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/acpid.nix b/nixos/modules/services/hardware/acpid.nix
> @@ -3,153 +3,189 @@
> [...]
> +          event = mkOption {
> +            type = types.str;
> +            description = lib.mdDoc (''
> +              Event type
> +            '' + lib.optionalString (!stage2) ''
> +
> +              ::: {.note}
> +              Many events will require kernel modules to be available via `boot.initrd.availableKernelModules`.

This is what I found https://wiki.archlinux.org/title/ACPI_modules
