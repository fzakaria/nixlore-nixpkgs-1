From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackages: add missing deependencies
Date: Tue, 14 Nov 2023 17:48:25 +0000
Message-ID: <267489.rc1393005093@nixpkgs.nixlore.dev>
In-Reply-To: <267489.patch.5de7fa529cba@nixpkgs.nixlore.dev>
References: <267489@nixpkgs.nixlore.dev> <267489.patch.5de7fa529cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267489#discussion_r1393005093
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -1,4 +1,11 @@
> -{ lib, stdenv, fetchNpmDeps, buildPackages, nodejs } @ topLevelArgs:
> +{ lib
> +, stdenv
> +, fetchNpmDeps
> +, buildPackages
> +, nodejs
> +, cctools

Shouldn't we just be accepting `darwin` here?

I was under the impression splitting up and inheriting darwin stuff in all-packages.nix was an anti-pattern that we've started discouraging, but I may be misremebering (I'm also on mobile or I'd look it up)
