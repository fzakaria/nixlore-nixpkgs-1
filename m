From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nekoray: macos support
Date: Sun, 01 Dec 2024 18:06:59 +0000
Message-ID: <319825.rc1864971252@nixpkgs.nixlore.dev>
In-Reply-To: <319825.patch.f206ae9ad255@nixpkgs.nixlore.dev>
References: <319825@nixpkgs.nixlore.dev> <319825.patch.f206ae9ad255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319825#discussion_r1864971252
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
> @@ -69,11 +70,13 @@ let
> [...]
>    installGeodata = lib.concatStringsSep "\n" (
>      lib.mapAttrsToList (filename: file: ''
> -      install -Dm644 ${file} "$out/share/nekoray/${filename}"
> +      install -Dm644 ${file} "$install_dir/${filename}"
>      '') geodata
>    );
> +
> +  stdenv' = if stdenv.isDarwin then overrideSDK stdenv "11.0" else stdenv;

This should no longer be needed, I think (after the next staging cycle).
