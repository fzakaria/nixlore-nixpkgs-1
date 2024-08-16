From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libva: fix building with llvm
Date: Fri, 16 Aug 2024 22:12:39 +0000
Message-ID: <330003.rc1720397657@nixpkgs.nixlore.dev>
In-Reply-To: <330003.rc1719497460@nixpkgs.nixlore.dev>
References: <330003@nixpkgs.nixlore.dev> <330003.rc1719497460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330003#discussion_r1720397657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
> @@ -66,4 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
>        lib.systems.inspect.platformPatterns.isStatic
>      ];
>    };
> +} // lib.optionalAttrs (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17") {

#335255
