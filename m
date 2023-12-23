From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] image/repart: build image with buildPackages
Date: Sat, 23 Dec 2023 20:17:33 +0000
Message-ID: <275283.rc1435696158@nixpkgs.nixlore.dev>
In-Reply-To: <275283.patch.f58c5e715444@nixpkgs.nixlore.dev>
References: <275283@nixpkgs.nixlore.dev> <275283.patch.f58c5e715444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275283#discussion_r1435696158
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
> @@ -90,8 +90,10 @@ in
>      };
>  
>      package = lib.mkPackageOption pkgs "systemd-repart" {
> -      default = "systemd";
> -      example = "pkgs.systemdMinimal.override { withCryptsetup = true; }";
> +      # We use buildPackages so that repart images are built with the build
> +      # platform's systemd, allowing for cross-compiled systems to work.
> +      default = [ "buildPackages" "systemd" ];

Now that I read this again,  do we need this to be buildPackages? Shouldn't callPackage splice this correctly itself?
