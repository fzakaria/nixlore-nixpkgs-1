From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Mon, 28 Apr 2025 09:00:08 +0000
Message-ID: <393287.rc2063229414@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2054862966@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2054862966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2063229414
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -220,19 +261,33 @@ in
> [...]
> +      bios = {
> +        path = mkOption {
> +          type = path;
> +          default = "${cfg.package.boot}/${cfg.package.multiboot}";
> +          defaultText = literalExpression "\${config.virtualisation.xen.package.boot}/\${config.virtualisation.xen.package.multiboot}";
> +          example = literalExpression "\${config.virtualisation.xen.package}/boot/xen-\${config.virtualisation.xen.package.version}";
> +          description = ''
> +            Path to the xen multiboot binary used for BIOS booting.

@SigmaSquadron - I've rebased and amended the commit to incorporate this change.
