From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Sun, 13 Jul 2025 18:33:46 +0000
Message-ID: <406725.rc2203488189@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2182376047@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2182376047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2203488189
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,200 @@
> [...]
> +  libxml2' = libxml2.overrideAttrs (oldAttrs: {
> +    src = fetchurl {
> +      hash = "sha256-J3KUyzMRmrcbK8gfL0Rem8lDW4k60VuyzSsOhZoO6Eo=";
> +      url = "mirror://gnome/sources/libxml2/2.13/libxml2-2.13.8.tar.xz";
> +    };
> +    meta = oldAttrs.meta // {
> +      knownVulnerabilities = oldAttrs.meta.knownVulnerabilities or [ ] ++ [
> +        "CVE-2025-6021"

The CVE is tagged fixed in https://gitlab.gnome.org/GNOME/libxml2/-/releases/v2.14.4#security only. The [commit](https://gitlab.gnome.org/GNOME/libxml2/-/commit/acbbeef9f5dcdcc901c5f3fa14d583ef8cfd22f0) was made May 27th, way after 2.13.8 was released. The code that was vulnerable (and was changed for 2.14.4) is already present in [2.13.8](https://gitlab.gnome.org/GNOME/libxml2/-/blob/v2.13.8/tree.c?ref_type=tags#L173). Not sure where you got that `2.12.6` number, it was only fixed in `2.14.4`.
