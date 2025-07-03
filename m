From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Thu, 03 Jul 2025 13:06:54 +0000
Message-ID: <406725.rc2182740848@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2182365400@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2182365400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2182740848
X-GitHub-Login: LeSuisse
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

> As far as I understand they have not been integrated into OpenVPN as they are simply subpar/insecure when better alternatives exist.

Calling it insecure seems to be a bit of leap. It feels a bit weird they are considering this to be a part of their threat model when their Wireguard backend is likely susceptible to the same sort of thing.

Having these out of tree patches might be an issue during OpenVPN upgrades.
