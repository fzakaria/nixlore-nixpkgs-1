From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: fix build for musl
Date: Thu, 03 Jul 2025 09:06:48 +0000
Message-ID: <422018.rc2182264086@nixpkgs.nixlore.dev>
In-Reply-To: <422018.patch.4f6cd9653618@nixpkgs.nixlore.dev>
References: <422018@nixpkgs.nixlore.dev> <422018.patch.4f6cd9653618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422018#discussion_r2182264086
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
> @@ -22,6 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-K+ZOcSnOyxHVkGKQ66EK9pT7nj5/n8IIoxHcM8qDfrA=";
>    };
>  
> +  patches = [ ./musl.patch ];

patches is already defined conditionally for i686, this will break *hard*
