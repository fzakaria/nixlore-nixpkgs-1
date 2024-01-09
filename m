From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] setuptools-rust-hook: Use correct python for cross
Date: Tue, 09 Jan 2024 18:20:26 +0000
Message-ID: <262123.rc1446449304@nixpkgs.nixlore.dev>
In-Reply-To: <262123.rc1445225966@nixpkgs.nixlore.dev>
References: <262123@nixpkgs.nixlore.dev> <262123.rc1445225966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262123#discussion_r1446449304
X-GitHub-Login: kjeremy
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

Yes it would be but that's part of #263082. I feel like if that got merged it would force us to address the cross-compilation issues.
