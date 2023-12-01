From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: "KDE6" prep, part 1
Date: Fri, 01 Dec 2023 22:29:41 +0000
Message-ID: <271444.rc1412627937@nixpkgs.nixlore.dev>
In-Reply-To: <271444.patch.8cf720ba33e5@nixpkgs.nixlore.dev>
References: <271444@nixpkgs.nixlore.dev> <271444.patch.8cf720ba33e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271444#discussion_r1412627937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qca/default.nix b/pkgs/development/libraries/qca/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +let
> +  isQt6 = lib.versions.major qtbase.version == "6";
> +in stdenv.mkDerivation rec {
> +  pname = "qca";
> +  version = "2.3.7";
> +
> +  src = fetchurl {
> +    url = "http://download.kde.org/stable/qca/${version}/qca-${version}.tar.xz";

```suggestion
    url = "mirror://kde/stable/qca/${version}/qca-${version}.tar.xz";
```
https://download.kde.org/download.php?url=/stable/qca/2.3.7/qca-2.3.7.tar.xz and https://ftp.gwdg.de/pub/linux/kde/stable/qca/2.3.7/qca-2.3.7.tar.xz works as expected
