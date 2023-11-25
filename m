From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rebuildable system & appliance
Date: Sat, 25 Nov 2023 19:09:53 +0000
Message-ID: <263462.rc1405204971@nixpkgs.nixlore.dev>
In-Reply-To: <263462.rc1382483933@nixpkgs.nixlore.dev>
References: <263462@nixpkgs.nixlore.dev> <263462.rc1382483933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263462#discussion_r1405204971
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
> @@ -18,6 +18,15 @@ with lib;
> [...]
> +  environment.defaultPackages = mkDefault [ ];
> +
> +  # The lessopen package pulls in Perl.
> +  programs.less.lessopen = mkDefault null;
> +
> +  # This pulls in nixos-containers which depends on Perl.
> +  boot.enableContainers = mkDefault false;
> +

Created #269970 for a simple eval warning when containers are used but disabled (e.g. by importing the minimal profile).
