From: "Blatzar" <Blatzar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Thu, 03 Jul 2025 10:24:23 +0000
Message-ID: <406725.rc2182427371@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2182365400@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2182365400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2182427371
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

As far as I understand they have not been integrated into OpenVPN as they are simply subpar/insecure when better alternatives exist. 
See https://github.com/OpenVPN/openvpn/pull/7#issuecomment-220348425 and https://tunnelblick.net/cOpenvpn_xorpatch.html

The patches basically allow you to scramble the traffic in order to bypass VPN blocks which uses basic packet inspection.
