From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili: update meta info
Date: Thu, 30 Nov 2023 02:22:36 +0000
Message-ID: <270830.rc1410080162@nixpkgs.nixlore.dev>
In-Reply-To: <270830.rc1410009630@nixpkgs.nixlore.dev>
References: <270830@nixpkgs.nixlore.dev> <270830.rc1410009630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270830#discussion_r1410080162
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/bilibili/default.nix b/pkgs/applications/video/bilibili/default.nix
> @@ -41,9 +41,10 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Electron-based bilibili desktop client";
>      homepage = "https://github.com/msojocs/bilibili-linux";
> -    license = licenses.mit;
> +    license = with licenses; [ unfree mit ];
>      maintainers = with maintainers; [ jedsek kashw2 ];
> -    platforms = platforms.unix;
> +    platforms = [ "x86_64-linux" ];

https://github.com/NixOS/nixpkgs/blob/feeae486deb50aab190d1dd46626a6c5f9f3f698/pkgs/applications/video/bilibili/default.nix#L11-L14

We used compiled amd64 binaries， should download aarch64 version for aarch64-linux，but I don't have a machine to test
