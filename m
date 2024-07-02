From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Tue, 02 Jul 2024 20:24:28 +0000
Message-ID: <324127.rc1663127953@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1663090808@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1663090808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1663127953
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -0,0 +1,241 @@
> [...]
> +, ffmpeg
> +, imagemagick
> +, libraw
> +, vips
> +, perl
> +}:
> +let
> +  buildNpmPackage' = buildNpmPackage.override { inherit nodejs; };

I would assume it's in case nodejs gets overridden on the input; we would want to use buildNpmPackage with that version of node
