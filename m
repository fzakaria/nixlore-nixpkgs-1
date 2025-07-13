From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libxml2: split to multiple versions, init libxml2_13, add patch for 5 CVEs
Date: Sun, 13 Jul 2025 18:40:43 +0000
Message-ID: <421740.rc2203489779@nixpkgs.nixlore.dev>
In-Reply-To: <421740.patch.2da008e2ee4e@nixpkgs.nixlore.dev>
References: <421740@nixpkgs.nixlore.dev> <421740.patch.2da008e2ee4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421740#discussion_r2203489779
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -1,169 +1,43 @@
> [...]
> +        url = "mirror://gnome/sources/libxml2/${lib.versions.majorMinor packages.libxml2_2_13.version}/libxml2-${packages.libxml2_2_13.version}.tar.xz";
> +        hash = "sha256-J3KUyzMRmrcbK8gfL0Rem8lDW4k60VuyzSsOhZoO6Eo=";
> +      };
> +      freezeUpdateScript = true;
> +      extraMeta = {
> +        knownVulnerabilities = [
> +          "CVE-2025-6021"
> +        ];

Because i now dug through this CVE again for #406725: I'd be willing to remove this knownVulnerabilities if you cherry-pick https://gitlab.gnome.org/GNOME/libxml2/-/commit/acbbeef9f5dcdcc901c5f3fa14d583ef8cfd22f0, that should be the fix. Still not ideal to pin an old libxml2, but the fix is there so we might as well pick it. It might make sense to add a known vulns nudging people away from old libxml2 anyways, but this particular CVE could be fixed and isn't much effort to fix afaict. Figured i'd put that info here, do what you want with that info.
