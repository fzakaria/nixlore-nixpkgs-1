From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialite: added patch to wrap call to xmlNanoHTTPCleanup()
Date: Fri, 11 Oct 2024 10:33:57 +0000
Message-ID: <347724.rc1796767677@nixpkgs.nixlore.dev>
In-Reply-To: <347724.rc1796097612@nixpkgs.nixlore.dev>
References: <347724@nixpkgs.nixlore.dev> <347724.rc1796097612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347724#discussion_r1796767677
X-GitHub-Login: jtojnar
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

I collected some of them here https://github.com/jtojnar/nixpkgs-hammering but mostly you need to get feel for conventions by osmosis.
