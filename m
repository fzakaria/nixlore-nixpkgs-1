From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-focaltech-2808-a658: init at 1.94.4
Date: Fri, 08 Nov 2024 20:06:40 +0000
Message-ID: <354311.rc1835006014@nixpkgs.nixlore.dev>
In-Reply-To: <354311.patch.8e67b23d40ba@nixpkgs.nixlore.dev>
References: <354311@nixpkgs.nixlore.dev> <354311.patch.8e67b23d40ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354311#discussion_r1835006014
X-GitHub-Login: Atemu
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

So this just... works in `makePkgconfigItem`? What wizardry is this?
