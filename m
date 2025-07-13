From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libxml2: split to multiple versions, init libxml2_13, add patch for 5 CVEs
Date: Sun, 13 Jul 2025 19:06:51 +0000
Message-ID: <421740.rc2203496297@nixpkgs.nixlore.dev>
In-Reply-To: <421740.rc2203489779@nixpkgs.nixlore.dev>
References: <421740@nixpkgs.nixlore.dev> <421740.rc2203489779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421740#discussion_r2203496297
X-GitHub-Login: gepbird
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

Thanks for sharing, I'll apply it as a patch :)

After removing it from `knownVulnerabilities`, we could add a warning for the package, but I'd rather not. For the end user it would be annoying (I understand this is your goal), but I assume most people would try to get rid of the warning while still using the package. Some proprietary software that doesn't get regular updates relies on this old `libxml2`, and usually we can't do much about it
