From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Tue, 06 Feb 2024 01:36:51 +0000
Message-ID: <284507.rc1479123246@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1479122958@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1479122958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1479123246
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -229,7 +230,7 @@ in
>        };
>  
>        assertions = [
> -        { assertion = cfg.enableNvidia && pkgs.stdenv.isx86_64 -> config.hardware.opengl.driSupport32Bit or false;
> +        { assertion = cfg.enableNvidia && pkgs.stdenv.isx86_64 && !cfg.package.supports-cdi -> config.hardware.opengl.driSupport32Bit or false;

won't notice the error if one removes the option later?
