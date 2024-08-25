From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyobjc-core: init at 10.3.1
Date: Sun, 25 Aug 2024 13:34:15 +0000
Message-ID: <336801.rc1730350753@nixpkgs.nixlore.dev>
In-Reply-To: <336801.patch.2ddb668beb79@nixpkgs.nixlore.dev>
References: <336801@nixpkgs.nixlore.dev> <336801.patch.2ddb668beb79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336801#discussion_r1730350753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +  cctools,
> +  darwin,
> +}:
> +let
> +  appleSDK = darwin.apple_sdk_11_0;
> +  inherit (appleSDK) MacOSX-SDK objc4;
> +  darwinFrameworks = appleSDK.frameworks;
> +  inherit (darwinFrameworks) Foundation GameplayKit MetalPerformanceShaders;

That aliasing can also easily be inlined.
