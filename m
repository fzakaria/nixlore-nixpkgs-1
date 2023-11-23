From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] default-gcc-version: 12 -> 13 if !isDarwin && !isAarch64
Date: Thu, 23 Nov 2023 13:32:51 +0000
Message-ID: <268097.rc1403395426@nixpkgs.nixlore.dev>
In-Reply-To: <268097.patch.4509adf30a7e@nixpkgs.nixlore.dev>
References: <268097@nixpkgs.nixlore.dev> <268097.patch.4509adf30a7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268097#discussion_r1403395426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gn/generic.nix b/pkgs/development/tools/build-managers/gn/generic.nix
> @@ -38,6 +38,10 @@ in stdenv.mkDerivation {
>      AppKit
>    ]);
>  
> +  env = lib.optionalAttrs (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.cc.version "13") {
> +    NIX_CFLAGS_COMPILE = "-w";
> +  };

Do they pass Werr? If so we should remove that instead
