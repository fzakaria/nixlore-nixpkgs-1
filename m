From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xplorer: use cargo-tauri.hook, fix icon loading
Date: Thu, 26 Jun 2025 21:08:50 +0000
Message-ID: <407130.rc2170014975@nixpkgs.nixlore.dev>
In-Reply-To: <407130.rc2169968753@nixpkgs.nixlore.dev>
References: <407130@nixpkgs.nixlore.dev> <407130.rc2169968753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407130#discussion_r2170014975
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xplorer/package.nix b/pkgs/by-name/xp/xplorer/package.nix
> @@ -1,98 +1,82 @@
> [...]
> -rustPlatform.buildRustPackage {
> -  inherit version src pname;
> -
> -  sourceRoot = "${src.name}/src-tauri";
> +  cargoRoot = "src-tauri";
> +  buildAndTestSubdir = "src-tauri";
>  
>    useFetchCargoVendor = true;

I will wait for the treewide removal (coming at the start of next month)
