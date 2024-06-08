From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlx-overlay-s: 0.3.2 -> 0.4.1
Date: Sat, 08 Jun 2024 07:34:35 +0000
Message-ID: <318200.rc1631938371@nixpkgs.nixlore.dev>
In-Reply-To: <318200.patch.e44476e542ee@nixpkgs.nixlore.dev>
References: <318200@nixpkgs.nixlore.dev> <318200.patch.e44476e542ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318200#discussion_r1631938371
X-GitHub-Login: kirillrdy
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

whats the issue with lockfile from src ?
