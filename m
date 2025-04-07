From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: simplify usage of headers
Date: Mon, 07 Apr 2025 19:59:42 +0000
Message-ID: <385341.rc2031926060@nixpkgs.nixlore.dev>
In-Reply-To: <385341.patch.6da0232e3cb5@nixpkgs.nixlore.dev>
References: <385341@nixpkgs.nixlore.dev> <385341.patch.6da0232e3cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385341#discussion_r2031926060
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
> @@ -69,7 +70,7 @@ let
>  
>    headersFetcher =
>      vers: hash:
> -    fetchurl {
> +    fetchzip {
>        url = "https://artifacts.electronjs.org/headers/dist/v${vers}/node-v${vers}-headers.tar.gz";

I recommend putting `name = "electron-{vers}-headers"` because the default name of  fetchzip based FOD (`"source"`) is misleading.
