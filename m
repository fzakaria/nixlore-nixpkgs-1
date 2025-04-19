From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: Remove use of apple_sdk framework stub paths
Date: Sat, 19 Apr 2025 00:11:02 +0000
Message-ID: <399040.rc2051268833@nixpkgs.nixlore.dev>
In-Reply-To: <399040.patch.a5cd73e594e6@nixpkgs.nixlore.dev>
References: <399040@nixpkgs.nixlore.dev> <399040.patch.a5cd73e594e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399040#discussion_r2051268833
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bullet/roboschool-fork.nix b/pkgs/development/libraries/bullet/roboschool-fork.nix
> @@ -26,36 +24,21 @@ stdenv.mkDerivation {
> [...]
> -      libGL
> -      libglut
> -    ]
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -      Cocoa
> -      OpenGL
> -    ];
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [

nit: as before
