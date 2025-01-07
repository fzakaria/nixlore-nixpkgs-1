From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdfresize: fix configure
Date: Tue, 07 Jan 2025 15:58:59 +0000
Message-ID: <368874.rc1905676577@nixpkgs.nixlore.dev>
In-Reply-To: <368874.patch.005b23108557@nixpkgs.nixlore.dev>
References: <368874@nixpkgs.nixlore.dev> <368874.patch.005b23108557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368874#discussion_r1905676577
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bd/bdfresize/package.nix b/pkgs/by-name/bd/bdfresize/package.nix
> @@ -13,7 +13,10 @@ stdenv.mkDerivation rec {
>      hash = "sha256-RAz8BiCgI35GNSwUoHdMqj8wWXWbCiDe/vyU6EkIl6Y=";
>    };
>  
> -  patches = [ ./remove-malloc-declaration.patch ];
> +  patches = [
> +    ./fix-configure.patch

Not blocking, but I would have used `substituteInPlace` for such a trivial change.
