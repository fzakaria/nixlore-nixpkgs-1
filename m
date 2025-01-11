From: "ShadowApex" <ShadowApex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Sat, 11 Jan 2025 22:26:36 +0000
Message-ID: <368017.rc1912266560@nixpkgs.nixlore.dev>
In-Reply-To: <368017.rc1911927895@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.rc1911927895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1912266560
X-GitHub-Login: ShadowApex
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

While this OpenGamepadUI derivation won't support `aarch64-linux` right now, I'll add this suggestion so it will be ready when we can support that architecture.
