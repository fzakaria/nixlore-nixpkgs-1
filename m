From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harfbuzz: add mingw32 support
Date: Tue, 19 Dec 2023 21:01:00 +0000
Message-ID: <273663.rc1431934406@nixpkgs.nixlore.dev>
In-Reply-To: <273663.patch.67024cb668e2@nixpkgs.nixlore.dev>
References: <273663@nixpkgs.nixlore.dev> <273663.patch.67024cb668e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273663#discussion_r1431934406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -11,26 +11,27 @@
>  , ninja
>  , gobject-introspection
>  , buildPackages
> -, withIntrospection ? lib.meta.availableOn stdenv.hostPlatform gobject-introspection && stdenv.hostPlatform.emulatorAvailable buildPackages
> +, withIntrospection ? if stdenv.hostPlatform.isMinGW then false else lib.meta.availableOn stdenv.hostPlatform gobject-introspection && stdenv.hostPlatform.emulatorAvailable buildPackages

Can we instead modify meta.platforms of gobject-introspection to not include mingw?
