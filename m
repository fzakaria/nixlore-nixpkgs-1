From: "Blatzar" <Blatzar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Thu, 03 Jul 2025 13:28:31 +0000
Message-ID: <406725.rc2182791387@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2182365400@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2182365400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2182791387
X-GitHub-Login: Blatzar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,200 @@
> [...]
> +let
> +  patchedPkgs =
> +    let
> +      baseURL = "https://github.com/Tunnelblick/Tunnelblick/raw/master/third_party/sources/openvpn";
> +    in
> +    appendOverlays [
> +      (final: prev: {
> +        # Nordvpn uses a patched openvpn in order to perform xor obfuscation

How you want to word the reason is just semantics in the end. Either way the patches are needed in NordVPN, but rejected in OpenVPN.

> Having these out of tree patches might be an issue during OpenVPN upgrades.

They not just might be an issue they will certainly be an issue, considering Tunnelblick is [replacing](https://github.com/Tunnelblick/Tunnelblick/commits/master/third_party/sources/openvpn) patches as opposed to just adding patches the current url will become outdated even if nothing in nixpkgs changes.
