From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlx-overlay-s: 0.3.2 -> 0.4.1
Date: Sat, 08 Jun 2024 07:37:25 +0000
Message-ID: <318200.rc1631939732@nixpkgs.nixlore.dev>
In-Reply-To: <318200.rc1631938371@nixpkgs.nixlore.dev>
References: <318200@nixpkgs.nixlore.dev> <318200.rc1631938371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318200#discussion_r1631939732
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlx-overlay-s/package.nix b/pkgs/by-name/wl/wlx-overlay-s/package.nix
> @@ -58,6 +61,10 @@ rustPlatform.buildRustPackage rec {
>  
>    env.SHADERC_LIB_DIR = "${lib.getLib shaderc}/lib";
>  
> +  prePatch = ''
> +    cp ${./Cargo.lock} Cargo.lock

The tagged commit is https://github.com/galister/wlx-overlay-s/commit/0fd356f3062edc60a0c65469ac9b428ae5c9b6a6, but that one didn't update the lockfile with the new crate version. That's why I took the `Cargo.lock` from https://github.com/galister/wlx-overlay-s/commit/8ae65083f90b34232da615bdb3bf1e9aa72fe4e5
