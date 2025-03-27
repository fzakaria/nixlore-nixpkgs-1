From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Thu, 27 Mar 2025 20:22:39 +0000
Message-ID: <393287.rc2017550860@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2013947220@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2013947220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2017550860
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

`xen.trace` has been left the way it is, I was just explaining how it works currently. `xen.trace` influences the `boot.params` value currently, that's how it adds the necessary commandline flags to the Xen kernel to enable debug logging. All this change does, is make sure the bootspec has access to the params. Adding the `params` to the the bootspec is the only change this PR makes which interacts with this value.
