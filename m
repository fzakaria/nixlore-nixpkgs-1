From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkspiffs: fix version number shown in help, cleanup
Date: Wed, 03 Jan 2024 16:47:51 +0000
Message-ID: <278475.rc1440670070@nixpkgs.nixlore.dev>
In-Reply-To: <278475.rc1440629941@nixpkgs.nixlore.dev>
References: <278475@nixpkgs.nixlore.dev> <278475.rc1440629941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278475#discussion_r1440670070
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mkspiffs/default.nix b/pkgs/tools/filesystems/mkspiffs/default.nix
> @@ -12,11 +12,18 @@ stdenv.mkDerivation rec {
> [...]
>    buildFlags = [ "dist" ];
> +
> +  postPatch = ''
> +    sed -i \
> +      -e 's/^VERSION ?=.*/VERSION ?= ${version}/' \
> +      -e 's/^SPIFFS_VERSION :=.*/SPIFFS_VERSION := unknown/' \
> +      Makefile
> +  '';

Ah yes, neat!
