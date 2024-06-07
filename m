From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julius: darwin build, add maintainer
Date: Fri, 07 Jun 2024 21:04:15 +0000
Message-ID: <318047.rc1631689252@nixpkgs.nixlore.dev>
In-Reply-To: <318047.patch.fc7e5a2b819f@nixpkgs.nixlore.dev>
References: <318047@nixpkgs.nixlore.dev> <318047.patch.fc7e5a2b819f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318047#discussion_r1631689252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/julius/default.nix b/pkgs/games/julius/default.nix
> @@ -5,8 +5,15 @@
> [...]
> +, runCommand
> +, darwin ? null
>  }:
> -
> +let
> +  darwinSymlinks = runCommand "julius-darwin-build-symlinks" { } ''
> +    mkdir -p $out/bin
> +    ln -s /usr/bin/sips /usr/bin/iconutil /usr/bin/codesign $out/bin

Wouldn't it be easier to append /usr/bin to PATH?
