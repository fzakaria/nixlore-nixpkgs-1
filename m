From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili: update meta info
Date: Thu, 30 Nov 2023 00:10:33 +0000
Message-ID: <270830.rc1410009630@nixpkgs.nixlore.dev>
In-Reply-To: <270830.patch.27e8db2bcfd3@nixpkgs.nixlore.dev>
References: <270830@nixpkgs.nixlore.dev> <270830.patch.27e8db2bcfd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270830#discussion_r1410009630
X-GitHub-Login: wegank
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

I'm pretty sure the package once worked fine on aarch64, so bad it doesn't now...
