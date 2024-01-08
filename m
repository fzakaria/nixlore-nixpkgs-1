From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] setuptools-rust-hook: Use correct python for cross
Date: Mon, 08 Jan 2024 19:22:09 +0000
Message-ID: <262123.rc1445225966@nixpkgs.nixlore.dev>
In-Reply-To: <262123.patch.8891c0a74a4c@nixpkgs.nixlore.dev>
References: <262123@nixpkgs.nixlore.dev> <262123.patch.8891c0a74a4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262123#discussion_r1445225966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -283,32 +347,89 @@ else let
> [...]
> +           !dep.stdenv.buildPlatform.isDarwin &&
> +           !dep.stdenv.hostPlatform.isDarwin &&
> +           !dep.stdenv.targetPlatform.isDarwin &&
> +
> +           !(list-of-shame ? ${approximate-pname})
> +          )
> +
> +            # Hi there!  If you're reading this, it's probably

This would be way easier to read and a lot less lines if we'd wrote one setence per line.
