From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Mon, 12 Feb 2024 00:03:04 +0000
Message-ID: <284507.rc1485694106@nixpkgs.nixlore.dev>
In-Reply-To: <284507.r1874464605@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.r1874464605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1485694106
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/singularity.nix b/nixos/modules/programs/singularity.nix
> @@ -84,6 +84,8 @@ in
>        } // optionalAttrs cfg.enableSuid {
>          enableSuid = true;
>          starterSuidPath = "/run/wrappers/bin/${cfg.package.projectName}-suid";
> +      } // optionalAttrs (cfg.enableNvidia && !cfg.package.supports-cdi) {
> +        enableNvidiaContainerCli = true;

`libnvidia-container` is not unfree so we can enable it unconditionally
