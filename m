From: "dvishal485" <dvishal485@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-focaltech-2808-a658: init at 1.94.4
Date: Fri, 08 Nov 2024 20:16:52 +0000
Message-ID: <354311.rc1835015979@nixpkgs.nixlore.dev>
In-Reply-To: <354311.rc1835006014@nixpkgs.nixlore.dev>
References: <354311@nixpkgs.nixlore.dev> <354311.rc1835006014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354311#discussion_r1835015979
X-GitHub-Login: dvishal485
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix b/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +      inherit (meta) description;
> +      cflags = [ "-I${variables.includedir}/libfprint-2" ];
> +      libs = [
> +        "-L${variables.libdir}"
> +        "-lfprint-2"
> +      ];
> +      variables = rec {
> +        prefix = "${placeholder "out"}";

Yeah, referred it from https://github.com/NixOS/nixpkgs/blob/8bba3c2d4607ae405deb1bff6c8247bfd48454fd/pkgs/development/compilers/tinycc/default.nix#L32-L51 and https://github.com/NixOS/nixpkgs/blob/8bba3c2d4607ae405deb1bff6c8247bfd48454fd/pkgs/development/libraries/stb/default.nix#L16-L27

This makes our custom pkg-config file, just like we wanted.
Yes, this just works!
