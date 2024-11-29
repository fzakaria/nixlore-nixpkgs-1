From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Fri, 29 Nov 2024 02:18:58 +0000
Message-ID: <359365.rc1862847042@nixpkgs.nixlore.dev>
In-Reply-To: <359365.rc1862729048@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev> <359365.rc1862729048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#discussion_r1862847042
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
> @@ -71,11 +79,38 @@ in
> [...]
> +        terminal_input --append serial
> +        terminal_output --append serial
> +      '';
> +    };
> +
> +    fileSystems = {
> +      "/" = {
> +        device = "/dev/disk/by-label/${cfg.label}";

Added `fileSystems.<name>.label` in the latest iteration.
