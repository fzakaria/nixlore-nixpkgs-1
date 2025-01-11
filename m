From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Sat, 11 Jan 2025 08:08:17 +0000
Message-ID: <368017.rc1911927895@nixpkgs.nixlore.dev>
In-Reply-To: <368017.patch.931f637cfa1b@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.patch.931f637cfa1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1911927895
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/opengamepadui.nix b/nixos/modules/programs/opengamepadui.nix
> @@ -0,0 +1,266 @@
> [...]
> +    '';
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    hardware.graphics = {
> +      # this fixes the "glXChooseVisual failed" bug, context: https://github.com/NixOS/nixpkgs/issues/47932
> +      enable = true;
> +      enable32Bit = true;

This prevents use on aarch64-linux. Is it absolutely needed?
