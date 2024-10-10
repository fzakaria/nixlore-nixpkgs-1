From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialite: added patch to wrap call to xmlNanoHTTPCleanup()
Date: Thu, 10 Oct 2024 21:09:45 +0000
Message-ID: <347724.rc1796097612@nixpkgs.nixlore.dev>
In-Reply-To: <347724.patch.1f09ed79a4fe@nixpkgs.nixlore.dev>
References: <347724@nixpkgs.nixlore.dev> <347724.patch.1f09ed79a4fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347724#discussion_r1796097612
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

It would be nice to move the comment inside so that it clearly matches the specific patch if more patches are added:

```nix
  patches = [
    # Drop use of deprecated libxml2 HTTP API.
    # From: https://www.gaia-gis.it/fossil/libspatialite/info/7c452740fe
    # see also: https://github.com/NixOS/nixpkgs/issues/347085
    ./xmlNanoHTTPCleanup.patch
  ];
```

Also, patches conventionally belong just after `src`.
