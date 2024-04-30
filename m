From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: 0.14.1 -> 0.15.0; added feature checks
Date: Tue, 30 Apr 2024 02:35:47 +0000
Message-ID: <307726.rc1584052937@nixpkgs.nixlore.dev>
In-Reply-To: <307726.rc1583236280@nixpkgs.nixlore.dev>
References: <307726@nixpkgs.nixlore.dev> <307726.rc1583236280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307726#discussion_r1584052937
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ironbar/package.nix b/pkgs/by-name/ir/ironbar/package.nix
> @@ -44,6 +47,9 @@ rustPlatform.buildRustPackage rec {
>      gsettings-desktop-schemas
>      libxkbcommon
>      openssl
> +    luajit
> +    lua51Packages.lgi
> +    libpulseaudio

This package doesn't currently feature check, looking at the file provided upstream there's a decent discrepancy between the two. 

 In https://github.com/NixOS/nixpkgs/pull/307726/commits/9ff1da6d1de964ce27e11f944b68e36e0097805b I've added a features attribute as well as the hasFeature function which can allow `features` to be overridden.
