From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialite: added patch to wrap call to xmlNanoHTTPCleanup()
Date: Fri, 11 Oct 2024 07:36:12 +0000
Message-ID: <347724.rc1796548758@nixpkgs.nixlore.dev>
In-Reply-To: <347724.rc1796097612@nixpkgs.nixlore.dev>
References: <347724@nixpkgs.nixlore.dev> <347724.rc1796097612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347724#discussion_r1796548758
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspatialite/default.nix b/pkgs/development/libraries/libspatialite/default.nix
> @@ -31,11 +31,15 @@ stdenv.mkDerivation rec {
>      geos # for geos-config
>    ];
>  
> +  # From: https://www.gaia-gis.it/fossil/libspatialite/info/7c452740fe
> +  # see also: https://github.com/NixOS/nixpkgs/issues/347085
> +  patches = [ ./xmlNanoHTTPCleanup.patch ];

> Also, patches conventionally belong just after src.

Indeed, it's better! Do you know if there is a document somewhere describing these kinds of convention or is it just a usage thing?
