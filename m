From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice{-cn}: fix bold font rendering glitch
Date: Mon, 18 Mar 2024 10:56:42 +0000
Message-ID: <291466.rc1528319619@nixpkgs.nixlore.dev>
In-Reply-To: <291466.patch.727a003d1709@nixpkgs.nixlore.dev>
References: <291466@nixpkgs.nixlore.dev> <291466.patch.727a003d1709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291466#discussion_r1528319619
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
> @@ -114,6 +115,14 @@ stdenv.mkDerivation rec {
>        substituteInPlace $i \
>          --replace /usr/bin $out/bin
>      done
> +
> +    rm -f $out/opt/kingsoft/wps-office/office6/libfreetype.so.6

`libfreetype` not provided by the upstream
