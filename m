From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Fri, 12 Apr 2024 10:50:29 +0000
Message-ID: <295107.rc1562386921@nixpkgs.nixlore.dev>
In-Reply-To: <295107.patch.f3d063820018@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev> <295107.patch.f3d063820018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#discussion_r1562386921
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
> @@ -0,0 +1,112 @@
> +{ stdenv,
> +  lib,
> +  boost,
> +  eigen,
> +  tbb_2021_8,

With versioned packages like these, you should take `tbb` as an input and then manually `callPackage` this derivation in `top-level/all-packages.nix` with the corresponding version

This is currently one of the shortcomings of [RFC-140](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md)
