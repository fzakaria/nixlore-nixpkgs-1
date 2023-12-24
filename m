From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: opengl -> impure-drivers.opengl
Date: Sun, 24 Dec 2023 23:33:06 +0000
Message-ID: <276558.rc1435891181@nixpkgs.nixlore.dev>
In-Reply-To: <276558.patch.e01d1a3882d9@nixpkgs.nixlore.dev>
References: <276558@nixpkgs.nixlore.dev> <276558.patch.e01d1a3882d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276558#discussion_r1435891181
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
> @@ -129,32 +156,35 @@ in
> [...]
> -      "L+ /run/opengl-driver - - - - ${package}"
> +      "L+ ${impurePath} - - - - ${package}"
>        (
>          if pkgs.stdenv.isi686 then
> -          "L+ /run/opengl-driver-32 - - - - opengl-driver"
> -        else if cfg.driSupport32Bit then
> -          "L+ /run/opengl-driver-32 - - - - ${package32}"
> +          "L+ ${impurePath32} - - - - ${impurePath}"

The target used to be a relative path (`"opengl-driver"`), now it's absolute (`"/run/opengl-driver"`). Shouldn't matter
