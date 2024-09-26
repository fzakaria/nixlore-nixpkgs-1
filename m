From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.koi: Fix changing theme and icons
Date: Thu, 26 Sep 2024 20:31:53 +0000
Message-ID: <344580.rc1777700550@nixpkgs.nixlore.dev>
In-Reply-To: <344580.patch.ae94af3add8f@nixpkgs.nixlore.dev>
References: <344580@nixpkgs.nixlore.dev> <344580.patch.ae94af3add8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344580#discussion_r1777700550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/koi/default.nix b/pkgs/kde/third-party/koi/default.nix
> @@ -19,8 +20,18 @@ stdenv.mkDerivation rec {
> [...]
> +    sed -i "s|@plasma-changeicons@|${plasma-workspace}/libexec/plasma-changeicons|g" src/icons.cpp
> +  '';
>    # See https://github.com/baduhai/Koi/blob/master/development/Nix%20OS/dev.nix
> -  sourceRoot = "source/src";
> +  sourceRoot = "source";
> +  preConfigure = ''
> +    cd src
> +  '';

Lets rather strip src from the patches
