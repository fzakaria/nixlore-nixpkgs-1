From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvme-rs: init
Date: Fri, 26 Sep 2025 23:59:35 +0000
Message-ID: <410730.rc2383695726@nixpkgs.nixlore.dev>
In-Reply-To: <410730.patch.74a08886b1ae@nixpkgs.nixlore.dev>
References: <410730@nixpkgs.nixlore.dev> <410730.patch.74a08886b1ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410730#discussion_r2383695726
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nvme-rs.nix b/nixos/modules/services/system/nvme-rs.nix
> @@ -0,0 +1,204 @@
> [...]
> +    enable = lib.mkEnableOption "nvme-rs, a monitoring service";
> +
> +    package = lib.mkPackageOption pkgs "nvme-rs" { };
> +
> +    settings = lib.mkOption {
> +      type = types.submodule {
> +        freeformType = settingsFormat.type;
> +        options = {

In the spirit of [RFC 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md), it may be worth considering whether every setting here needs its own separate option. This is not a blocker, though; just some general advice for writing NixOS modules.
