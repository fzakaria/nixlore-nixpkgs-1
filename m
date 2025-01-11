From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: Fix libwacom-show-stylus
Date: Sat, 11 Jan 2025 17:12:13 +0000
Message-ID: <372392.rc1912097985@nixpkgs.nixlore.dev>
In-Reply-To: <372392.rc1908962190@nixpkgs.nixlore.dev>
References: <372392@nixpkgs.nixlore.dev> <372392.rc1908962190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372392#discussion_r1912097985
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libwacom/package.nix b/pkgs/by-name/li/libwacom/package.nix
> @@ -37,14 +37,18 @@ stdenv.mkDerivation (finalAttrs: {
>      pkg-config
>      meson
>      ninja
> -    python3

You are right! It is needed.
I tried `nix-build -A pkgsCross.aarch64-multiplatform.libwacom`.
It fails without and succeeds with.
