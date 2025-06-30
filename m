From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add knownVulnerabilities to old libxml2
Date: Mon, 30 Jun 2025 10:45:49 +0000
Message-ID: <421204.rc2174780215@nixpkgs.nixlore.dev>
In-Reply-To: <421204.patch.ce31d25ace77@nixpkgs.nixlore.dev>
References: <421204@nixpkgs.nixlore.dev> <421204.patch.ce31d25ace77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421204#discussion_r2174780215
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
> @@ -90,13 +90,18 @@ let
>      '';
>    };
>  
> -  libxml2' = libxml2.overrideAttrs rec {
> +  libxml2' = libxml2.overrideAttrs (oldAttrs: rec {
>      version = "2.13.8";
>      src = fetchurl {
>        url = "mirror://gnome/sources/libxml2/${lib.versions.majorMinor version}/libxml2-${version}.tar.xz";

Can also do this
```suggestion
  libxml2' = libxml2.overrideAttrs (finalAttrs: oldAttrs: {
    version = "2.13.8";
    src = fetchurl {
      url = "mirror://gnome/sources/libxml2/${lib.versions.majorMinor version}/libxml2-${finalAttrs.version}.tar.xz";
```
