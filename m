From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Wed, 26 Mar 2025 11:34:24 +0000
Message-ID: <393287.rc2013947220@nixpkgs.nixlore.dev>
In-Reply-To: <393287.patch.c0dcc49d242d@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.patch.c0dcc49d242d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2013947220
X-GitHub-Login: SigmaSquadron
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

Seems like only the `systemd-boot` builder supports this? (Haven't seen anything related in the limine script) If so, please add something in the description saying that this only affects `systemd-boot` users.
