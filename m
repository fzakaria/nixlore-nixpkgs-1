From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: 0.5.1 -> 0.5.4
Date: Sun, 15 Dec 2024 01:58:26 +0000
Message-ID: <360651.rc1885456535@nixpkgs.nixlore.dev>
In-Reply-To: <360651.rc1864722506@nixpkgs.nixlore.dev>
References: <360651@nixpkgs.nixlore.dev> <360651.rc1864722506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360651#discussion_r1885456535
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
> @@ -80,47 +75,33 @@ rustPlatform.buildRustPackage {
>    # Also modify tauri.conf.json so that it expects the resources at the new location
>    postPatch = ''
>      substituteInPlace ./tauri.conf.json \
> -      --replace '"distDir": "../dist",' '"distDir": "dist",' \
> -      --replace '"beforeBuildCommand": "yarn run build",' '"beforeBuildCommand": "",'
> +      --replace-fail '"frontendDist": "../dist",' '"frontendDist": "dist",' \
> +      --replace-fail '"beforeBuildCommand": "yarn run build",' '"beforeBuildCommand": "",'

I've made it into a single file now
