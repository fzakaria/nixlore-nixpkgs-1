From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Mon, 14 Jul 2025 20:31:16 +0000
Message-ID: <406725.rc2205754446@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2182376047@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2182376047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2205754446
X-GitHub-Login: different-error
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

Ah woops, I made a mistake! I misunderstood the CVE as it said `unaffected from 0:2.12.5-7.el10_0`, and since `2.12.5-7.el10_0 < 2.12.6 < 2.13.8` in semver.. I now understand that does not follow. Thanks for clarifying!

Looks like [421740](https://github.com/NixOS/nixpkgs/pull/421740) resolves the CVE, I intend to use `libxml2_13` once the pr merges.
