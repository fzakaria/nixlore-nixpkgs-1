From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unityhub: drop 2019 support to fix build, 3.12.1 -> 3.13.1
Date: Sun, 03 Aug 2025 21:51:14 +0000
Message-ID: <422785.rc2250148370@nixpkgs.nixlore.dev>
In-Reply-To: <422785.patch.b18b32ed5044@nixpkgs.nixlore.dev>
References: <422785@nixpkgs.nixlore.dev> <422785.patch.b18b32ed5044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422785#discussion_r2250148370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
> @@ -96,17 +96,17 @@ stdenv.mkDerivation rec {
> [...]
>          gdk-pixbuf
> -        libxml2
> +        (libxml2.overrideAttrs rec {
> +          version = "2.13.8";
> +          src = fetchurl {
> +            url = "mirror://gnome/sources/libxml2/${lib.versions.majorMinor version}/libxml2-${version}.tar.xz";
> +            hash = "sha256-J3KUyzMRmrcbK8gfL0Rem8lDW4k60VuyzSsOhZoO6Eo=";
> +          };

```suggestion
          };
          meta = oldAttrs.meta // {
            knownVulnerabilities = oldAttrs.meta.knownVulnerabilities or [ ] ++ [
              "CVE-2025-6021"
            ];
          };
```
