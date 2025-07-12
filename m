From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Sat, 12 Jul 2025 18:02:44 +0000
Message-ID: <406725.rc2202852450@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2182376047@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2182376047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2202852450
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

Hmm this looks like a copy-pasta mistake on my part. [CVE-2025-6021](https://www.cve.org/CVERecord?id=CVE-2025-6021) does not affect >= 2.12.6 and afaik there are no CVEs for 2.13.8 ([list of libxml2 CVEs](https://www.cve.org/CVERecord/SearchResults?query=libxml2)).

I don't know why [one](https://github.com/NixOS/nixpkgs/blame/a328e664b00c853197702757042f58cf99c2a3e2/pkgs/by-name/ci/ciscoPacketTracer7/package.nix#L53), [two](https://github.com/NixOS/nixpkgs/blame/a328e664b00c853197702757042f58cf99c2a3e2/pkgs/applications/networking/remote/citrix-workspace/generic.nix#L93), [three](https://github.com/NixOS/nixpkgs/blame/a328e664b00c853197702757042f58cf99c2a3e2/pkgs/by-name/ci/ciscoPacketTracer8/package.nix#L44) mentions CVE-2025-6021. Maybe @alyssais can help?
