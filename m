From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyobjc-core: init at 10.3.1
Date: Sun, 25 Aug 2024 13:33:09 +0000
Message-ID: <336801.rc1730350011@nixpkgs.nixlore.dev>
In-Reply-To: <336801.patch.2ddb668beb79@nixpkgs.nixlore.dev>
References: <336801@nixpkgs.nixlore.dev> <336801.patch.2ddb668beb79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336801#discussion_r1730350011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    apple_libffi
> +    Foundation
> +    GameplayKit
> +    MetalPerformanceShaders
> +  ];
> +  hardeningDisable = [ "strictoverflow" ]; # -fno-strict-overflow is not supported in clang on darwin
> +  NIX_CFLAGS_COMPILE = [ "-Wno-error=deprecated-declarations" ];
> +  prePatch = ''

This must be postPatch
