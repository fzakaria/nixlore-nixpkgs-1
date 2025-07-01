From: "stefan-matic" <stefan-matic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: viber: missing shared library libxml2
Date: Tue, 01 Jul 2025 09:42:18 +0000
Message-ID: <421440.c3023033031@nixpkgs.nixlore.dev>
In-Reply-To: <421440@nixpkgs.nixlore.dev>
References: <421440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421440#issuecomment-3023033031
X-GitHub-Login: stefan-matic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some quick AI slop I did as a workaround to make it start

```
{ config, pkgs, ... }:

let
  # Use libxml2 version that provides libxml2.so.2
  libxml2-compat = pkgs.libxml2.overrideAttrs (oldAttrs: rec {
    version = "2.13.8";
    src = pkgs.fetchurl {
      url = "https://download.gnome.org/sources/libxml2/${pkgs.lib.versions.majorMinor version}/libxml2-${version}.tar.xz";
      hash = "sha256-J3KUyzMRmrcbK8gfL0Rem8lDW4k60VuyzSsOhZoO6Eo=";
    };
  });

  # Create a wrapped version of Viber with the correct libxml2
  viber-fixed = pkgs.symlinkJoin {
    name = "viber-fixed";
    paths = [ pkgs.viber ];
    buildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/viber \
        --prefix LD_LIBRARY_PATH : "${libxml2-compat.out}/lib"
    '';
  };
in
{
  home.packages = [ viber-fixed libxml2-compat ];
}
```

@jagajaga fyi
