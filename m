From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Thu, 03 Jul 2025 09:58:03 +0000
Message-ID: <406725.rc2182376047@nixpkgs.nixlore.dev>
In-Reply-To: <406725.r2982518166@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.r2982518166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2182376047
X-GitHub-Login: LeSuisse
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

At least it's tagged but it does not bring confidence in the whole thing. What are upstream plan to handle this issue?

We probably should not integrate software in nixpkgs that are tagged with `knownVulnerabilities` from the moment they are integrated. That does not seem to be the right approach to maintain an healthy package set.
